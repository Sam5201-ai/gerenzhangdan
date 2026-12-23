-- 还款记录幂等改造：客户端为每笔还款生成唯一 client_msg_id（本地 payment_ 前缀 id），
-- 云端超时重试时会复用同一 client_msg_id，服务端据此去重，防止同一笔还款插入两条记录
alter table public.repayment_records add column if not exists client_msg_id text;

create unique index if not exists uq_repayment_records_openid_client_msg_id
  on public.repayment_records(openid, client_msg_id)
  where client_msg_id is not null;
