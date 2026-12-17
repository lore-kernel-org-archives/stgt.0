Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797542758;
	b=jHnsTqz+EAeUymJoP5bwkIlT/Ivq8EgBJcOnrFlZ1+rP31rSynopAaCINrBxT//aWG5l
	 cSo+SgnWBxzq7l0WzYu4HLC61UYI6nHRx6aUtC5PShZf0Qdmeul6ZXQ4PD4B40L9Euqhw
	 1aU/SKFPusZzRjuhnN82uKBy5LObVB/hP7uEOR1PnlXxE97X9l4v54pR4iGea5BDSMDks
	 N/0X5fSGncYQeGRm9b1UzenCl0JnrDbrHs8dyoS+f6zKChF1P9FKPQonV2UrZxcL2Qqhy
	 AQbHX7aNpqDMqJmlS+GWrVEV+BYsgPXJHzLqpZ5hyQ9rGIhDoGMkhUevI2bXwVRjh4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=ekiRirLgSmAl6WQr83ltJcZb22f8/XK3pYu6Q+KiCow=;
	b=kTad8n3Pz5/bsXR2onEkEboCttuW5nNp5VPDyUAgZm01W6dVWwwqMae5h/V+1gyBqjHr
	 0pWVVnTzzfKjlAOu9426j7fQvDLo+crRMNNAJSWAhFmCZiiFQGUkVSQRB/mEkd7eDbv2L
	 QcODpwiR07/YtKCkvutxl2wOAx0Uctaqd9mIrPX6YARh8dbC0GRnExzrWnld69F91R+B3
	 qxnTWZyxe0Zv/MaGpKsOT+lqXXjkBLJIog8i9Km8z1kPlovjrO+lOqsVg9KAuHceXs/ZU
	 Q5ZhLokcQl/VtfMl1Y5eu7/SxXHC5yMk8OmyF62e3LzE0qBQB616r8RETU+3wSgTktA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="W+/Ho/jP";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FEE7606A31D
	for <stgt@vger.kernel.org>; Thu, 17 Dec 2026 21:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FEE7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W+/Ho/jP
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67db0791748so1178627d50.1
        for <stgt@vger.kernel.org>; Thu, 17 Dec 2026 13:25:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797542757; cv=none;
        d=google.com; s=arc-20260327;
        b=VDutZXCpSV9wVmBPOPG7b6EROWKs8/a/QHzbrWLKRmm6V31Ims8QaQ/vJJZbNxKFr4
         FpC5RQtbhzj2g3q2ooPWVl/RRNGJjpEroZswp3P/ur1ug4zdz72aVwlBjD7+MSKUh+u0
         Qty7spC5ny4kXSYw8+CyNx91gj/xIx2DUG5tC0n900OFTTUXFAiUfu48lQ6+L7vwfq0K
         FysgmHAe13UuvLAdxin/xKk00+J5zI1zl7++Kw5Jn42l5bXiC92t5cJM31JAndxh7dLi
         QQXuWmsj8fP66PRteGcSNtPrFnTC1EMC6p1XMKAN6p12XYsBctY7mF+APGaBw5fsUMUG
         OGFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=ekiRirLgSmAl6WQr83ltJcZb22f8/XK3pYu6Q+KiCow=;
        fh=9h1NZr1Rjcym2OYddVlHFRbJVowewzvocfSE87NxNMI=;
        b=iJTjL2K27NAqZpYtLSsSlf0Kw6BoblKZ5acbQxo6sbgjc9CarTcnkTjS1uYgBy7zBe
         8rhxdZEFV97b99e0hJXZPPaFgoNYTUvqcAmEvdPJNk9TWYGehYKsiIGLEkMF3oKzSan9
         QvGrq5/+LdF+viDzgFH0M33Pb5M4Bwttw0WMDAgO1rxzNCnPIXMuiJj1p64UwMeBvvNZ
         D83No5IWm6mv0Jz20ScP/QdQi4uBtRNOVKVc4i7HIoytX7Fh+soCoObKy4XgdD7SNKBq
         G8eD+508R7nw6wEHCX7oY3phF5d+iKXtaj1gbzW8TZJfe7f0sNTxmt/kyBBUZUKZ/XHn
         zCCQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797542757; x=1798147557; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ekiRirLgSmAl6WQr83ltJcZb22f8/XK3pYu6Q+KiCow=;
        b=W+/Ho/jPvtP/M3PenCHBOsDbXGL/kMN+yzfu5lFmz4iFOFU2LsHxnW0lHLYtcvKNl3
         nHQNHzYBIfmqKrhgpV5jLT6PNnPkjgYPFHuRuqqUnoAyNHp4jEuPGZkYE5dq3p0t/Y14
         SrHl9x++HwVWEMjCfcxOP5U5XQGQZvD7KsudfeoUw8BvIzzCDYEkCSfjqLpH6gKMnq5L
         KPwoRx+wmoVJ0EElFgNgNbCA1gd3Bj3YdCsI/F/VQWKFlf6rC5uE6hVSmHIIIHuBI/Yy
         MiiAy6Wcp0vc1UhXLCMuTiN3FU3Qyb3L01l+OMFzTC8JqBtT1yPAPfKP0OrWcLHvQYZt
         laKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542757; x=1798147557;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ekiRirLgSmAl6WQr83ltJcZb22f8/XK3pYu6Q+KiCow=;
        b=VtdwFR4FX+/ZeVw1KpU1WaBC/BrBD/NGCqljTYOz1xtrtWH/9Q5qT27KhR1Ecgl1+W
         wY+3O7hVsZDWs45JIrQrbRh6lvSALLHMxVyW+8c2rnpGf7/u89prqtWBNgeGtopzl0pt
         DpUa3quLHOv5WvBsK9ZQnBFe23YMDb0nT+I9jCwDQX27cOkxHJ0/DFy5v6M1EIt6U+DO
         p7vmU1kWLm/qcygEiNHWRMGqHhTdfFH8p+S9uVYk7VkddE8HAfbSL7VG7w6egaagBylS
         y0mFtWfhguT/Nw35muvV75P9QQ1athuTZRGn05PnfSxj+kcqVVtS1etkOyVWrXq5jEwY
         MW9A==
X-Gm-Message-State: AB4q+uG7yEkGMX5n3+9Hfxg+lRbjuXBdIVhC+ybCZ/pRLTbCdtSg6RBC
	LrMpW6wYzk2uXf19U7kXvEXPcc5itKeE+pYLdmHf2azXK/DD1LjGOS2NhTUSmg7QSXBDF+QFnQe
	1Mu6Xv+O6TX54THVju0UxXthd40SbTkscOXPOcRs=
X-Gm-Gg: AZFdTZd98oH4Os7KiQNYGKzWrGcrW87VatXDWOwAQKDLR7P35s0HGoOKEQxzpZUBEM5
	AAgMlKUFZmNeIPpcHlGr0q6niTVd7Ffb8Jumc6TuDr4wM+3BlzAhBC40jSyXLRcsqLKZ0toczAK
	trZmPYRf7zIoZ2wGvgIvTSK1nI5fZMSJ2i/FOCmrza7OWnWq47B7KNkPdwd3V857H/SPkaoIzRb
	4j3O6oiPjG6yMsxL/tJeEdvyGvrt/vAujY+uWFwspGz+SW29RqgrPvt0MwKBw+w422J8ZTwgopo
	cBtOhtxaMSJyKfq+EBcwF/1Yyx9PPBmMpKhPd4jgT/l8i7HunqBHWQpiGwqqxswToSnXWlLNymC
	ktTU9mRXFfvUg6OSJoDacISPLTRL6VoeXaOYAwSY9LAHRVApT4JZV0ShHISHCvR+aG1mASQrHEh
	bk7x0vQgLFYwf4s1j1Ba3NYxXHnFB6I4NMJhwCTfF+bJrVDm1O7Bbw69Z1if00L8qHLYoDMUmBW
	ZndaBe76Q0TPMoW3s+0ijj0+NJbcnw=
X-Received: by 2002:a05:690e:440f:b0:67d:b78c:71f5 with SMTP id
 956f58d0204a3-680bd5d2af5mr946018d50.57.1797542756539; Thu, 17 Dec 2026
 13:25:56 -0800 (PST)
X-Mailing-List: stgt@vger.kernel.org
List-Id: <stgt.vger.kernel.org>
List-Post: <mailto:stgt@vger.kernel.org>
List-Help: <mailto:stgt+help@vger.kernel.org>
List-Subscribe: <mailto:stgt+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stgt+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stgt+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Thiago Campos <trpcampos@gmail.com>
Date: Thu, 17 Dec 2026 18:25:28 -0300
X-Gm-Features: Aa3M54oU6S_9xjVxsarUnVwEVCv74xraz6an7QCFZovIGTlzHUBU0gtuoFt3Xs0
Message-ID: <CANcW6fxVDPrLMw1zyB_RAfVCtMSzqoU06HpMT-zqOa060RJKRA@mail.gmail.com>
Subject: Four remote iscsi_task lifetime bugs, one leaks another initiator's data
To: stgt@vger.kernel.org
Cc: fujita.tomonori@gmail.com
Content-Type: text/plain; charset="UTF-8"

We read another initiator's data off a running target. Attacker's iSCSI session
asks for a write, abandons it, and then reads back whole 4 KiB pages belonging
to a different user on a different LUN, using nothing but ordinary SCSI
commands. On a target with no incoming account, which accepts AuthMethod=None,
that needs no credentials.

We demonstrated it on three separate machines against an ordinary Debian host
running the kernel initiator with a mounted ext4 filesystem. The attacker
received the victim's file pages byte for byte, SHA-256 equal to the victim's
own write log, and separately its ext4 journal blocks. On loopback it is 10 of
10 fresh daemons at 4096 bytes. The daemon can stay up throughout, and nothing
in its log marks it.

The cause is one of four post-login lifetime errors on b4e4817 that let any
logged-in initiator free or double complete an iscsi_task still in use. All
four also crash tgtd, which takes every exported session with it.

1. iscsi_scsi_cmd_execute(), iscsid.c: a task queued on tx_clist for its R2T
   accepts an unsolicited Data-Out, r2t_count hits zero while it is still
   queued, and the command is answered and freed without SCSI ever seeing it.
2. abort_cmd(), target.c: ABORT TASK of a queued command calls __cmd_done()
   and target_cmd_io_done(), so it leaves the nexus list twice.
3. iscsi_tcp_conn_close(), iscsi_tcp.c: during a Data-Out PDU, conn->rx_task
   is released a second time by the cleanup loops.
4. iscsi_tcp_conn_close() via post_cmd_done(): completing one queued command
   frees another the teardown walk still holds.

Bug 1 is the one that leaks. The prematurely freed Data-Out buffer is handed to
the next command of the same size class, so another initiator's in-flight write
data sits in the attacker's own buffer and is written to the attacker's LUN,
where a plain READ retrieves it.

The PoC is rough and we didn't try to optimize it so, in our lab, results varied
but existed. On the three real hosts tgtd died in 6 rounds of 8, which ends the
attack each time, and the disclosure was intermittent. The victim's write has to
reach the server about 3 to 30 ms after the trigger, so beyond roughly 20 ms of
round trip an attacker cannot aim at a chosen write, though a SAN at 0.1 to 0.5
ms sits well inside the window. Again, optimizing the PoC and expanding research
would most probably improve that result.

Reproducers, each against its own tgtd on 127.0.0.1 with one file LUN:
  1. WRITE(10) needing an R2T, then a Data-Out header with the data withheld
  2. READ of 64 KiB, an ORDERED TEST UNIT READY, then ABORT TASK for it
  3. WRITE(10) with CmdSN ahead of the window, a Data-Out header, then close
  4. three commands in reverse CmdSN order, then close

Patch 1 fixes bugs 1 to 3. Patch 2 stops the bug 4 crash but leaks ~20 kB per
trigger, since a task owned by a backing store thread is skipped and never
reclaimed. Better than a crash, but the real fix is refcounting, your call.

Full write-up and a recording of the demonstration on request anytime.

Reported by Thiago Campos.

----------------------------------------------------------------------
[PATCH 1/2] iscsi: fix three remote iscsi_task lifetime bugs

Track the queued-for-R2T state in a task flag and reject a Data-Out that
arrives before the R2T was sent. Clear rx_task for a Data-Out opcode before
the conn_close loops run. In abort_cmd(), dequeue and complete as aborted,
leaving the accounting to target_cmd_done().

Signed-off-by: Thiago Campos <trpcampos@gmail.com>

diff --git a/usr/iscsi/iscsid.c b/usr/iscsi/iscsid.c
index 654818a..98486f8 100644
--- a/usr/iscsi/iscsid.c
+++ b/usr/iscsi/iscsid.c
@@ -1387,8 +1387,10 @@ int iscsi_scsi_cmd_execute(struct iscsi_task *task)
  int ret = 0;

  if ((req->flags & ISCSI_FLAG_CMD_WRITE) && task->r2t_count) {
- if (!task->unsol_count)
+ if (!task->unsol_count) {
  list_add_tail(&task->c_list, &task->conn->tx_clist);
+ set_task_r2t_queued(task);
+ }
  goto no_queuing;
  }

@@ -1580,6 +1582,21 @@ found:
  task->r2t_count,
  ntoh24(req->dlength), be32_to_cpu(req->offset));

+ /*
+ * The task waits on tx_clist for its R2T to be sent. The
+ * initiator cannot answer an R2T that it has not received, and
+ * the command allows no unsolicited data. If this Data-Out were
+ * accepted, r2t_count could drop to zero while the task is
+ * still queued for transmit, and iscsi_scsi_cmd_tx_start()
+ * would send a SCSI Response for, and then free, a command
+ * that the SCSI layer never saw or still works on.
+ */
+ if (task_r2t_queued(task)) {
+ eprintf("data-out before the R2T was sent: itt %x\n",
+ req->itt);
+ return -EINVAL;
+ }
+
  /*
  * The data goes to task->data at the offset the initiator
  * chose. Make sure it stays inside the buffer allocated for
@@ -2143,6 +2160,8 @@ static int iscsi_scsi_cmd_tx_start(struct
iscsi_task *task)
  enum data_direction data_dir = scsi_get_data_dir(&task->scmd);
  int err = 0;

+ clear_task_r2t_queued(task);
+
  switch (data_dir) {
  case DATA_NONE:
  err = iscsi_cmd_rsp_build(task);
diff --git a/usr/iscsi/iscsid.h b/usr/iscsi/iscsid.h
index 7932bcb..68e9c47 100644
--- a/usr/iscsi/iscsid.h
+++ b/usr/iscsi/iscsid.h
@@ -280,6 +280,7 @@ struct iscsi_target {
 enum task_flags {
  TASK_pending,
  TASK_in_scsi,
+ TASK_r2t_queued,
 };

 struct iscsi_portal {
@@ -303,6 +304,10 @@ extern char *portal_arguments;
 #define clear_task_in_scsi(t) ((t)->flags &= ~(1 << TASK_in_scsi))
 #define task_in_scsi(t) ((t)->flags & (1 << TASK_in_scsi))

+#define set_task_r2t_queued(t) ((t)->flags |= (1 << TASK_r2t_queued))
+#define clear_task_r2t_queued(t) ((t)->flags &= ~(1 << TASK_r2t_queued))
+#define task_r2t_queued(t) ((t)->flags & (1 << TASK_r2t_queued))
+
 extern int lld_index;
 extern struct list_head iscsi_targets_list;

diff --git a/usr/iscsi/iscsi_tcp.c b/usr/iscsi/iscsi_tcp.c
index 50f6cbf..c764e52 100644
--- a/usr/iscsi/iscsi_tcp.c
+++ b/usr/iscsi/iscsi_tcp.c
@@ -548,6 +548,17 @@ static void iscsi_tcp_conn_close(struct
iscsi_connection *conn)

  dprintf("session %p %d\n", conn->session, conn->session->refcount);

+ /*
+ * During a Data-Out PDU rx_task is the command that the data
+ * belongs to, not a task of its own. It is on conn->task_list,
+ * and maybe on pending_cmd_list or tx_clist too, so the loops
+ * below release it. Do not release it a second time.
+ */
+ if (conn->rx_task &&
+    (conn->req.bhs.opcode & ISCSI_OPCODE_MASK) ==
+    ISCSI_OP_SCSI_DATA_OUT)
+ conn->rx_task = NULL;
+
  /*
  * We just closed the ep so we are not going to send/recv anything.
  * Just free these up since they are not going to complete.
diff --git a/usr/target.c b/usr/target.c
index e57d771..35cfa9e 100644
--- a/usr/target.c
+++ b/usr/target.c
@@ -1382,7 +1382,21 @@ static int abort_cmd(struct target *target,
struct mgmt_req *mreq,
  cmd->mreq = mreq;
  err = -EBUSY;
  } else {
- __cmd_done(target, cmd);
+ /*
+ * The command waits in the device queue and was never
+ * performed. Take it off the queue and complete it as
+ * aborted. Do not call __cmd_done() here: the transport
+ * calls target_cmd_done() when the response is sent, and
+ * that is the one place that takes the command off the
+ * nexus list and counts down active_cmd. Count the
+ * command as active until then, and as a simple command
+ * so that it does not clear a block it never set.
+ */
+ list_del(&cmd->qlist);
+ clear_cmd_queued(cmd);
+ cmd->attribute = MSG_SIMPLE_TAG;
+ cmd->dev->cmd_queue.active_cmd++;
+ set_cmd_processed(cmd);
  target_cmd_io_done(cmd, TASK_ABORTED);
  }
  return err;

----------------------------------------------------------------------
[PATCH 2/2] iscsi: do not free a task a backing store thread still owns

Skip a task that is in SCSI during teardown, let the I/O completion release
it, and use list_del_init() so the walk cannot unlink through freed memory.

Signed-off-by: Thiago Campos <trpcampos@gmail.com>

diff --git a/usr/iscsi/iscsid.c b/usr/iscsi/iscsid.c
index 98486f8..97509de 100644
--- a/usr/iscsi/iscsid.c
+++ b/usr/iscsi/iscsid.c
@@ -1271,6 +1271,15 @@ void iscsi_free_task(struct iscsi_task *task)
  struct iscsi_connection *conn = task->conn;

  list_del(&task->c_siblings);
+ /*
+ * A task can still be linked on conn->tx_clist or on
+ * session->pending_cmd_list here: the SCSI completion of one command
+ * can free another command's task from inside a list walk over either
+ * list. Unlink it so that the walk does not continue through a freed
+ * node. c_list is kept initialised rather than NULLed so that this is
+ * safe whether or not the task was on a list.
+ */
+ list_del_init(&task->c_list);

  if (task_opcode(task) == ISCSI_OP_SCSI_CMD)
  list_del(&task->c_hlist);
@@ -1652,7 +1661,7 @@ static int iscsi_task_queue(struct iscsi_task *task)
  if (be32_to_cpu(task->req.statsn) != cmd_sn)
  return 0;

- list_del(&task->c_list);
+ list_del_init(&task->c_list);
  clear_task_pending(task);
  goto retry;
  } else {
@@ -2368,7 +2377,7 @@ static int iscsi_task_tx_start(struct
iscsi_connection *conn)
  task->offset,
  task->r2t_count);

- list_del(&task->c_list);
+ list_del_init(&task->c_list);

  switch (task->req.opcode & ISCSI_OPCODE_MASK) {
  case ISCSI_OP_SCSI_CMD:
diff --git a/usr/iscsi/iscsi_tcp.c b/usr/iscsi/iscsi_tcp.c
index c764e52..6012399 100644
--- a/usr/iscsi/iscsi_tcp.c
+++ b/usr/iscsi/iscsi_tcp.c
@@ -570,7 +570,7 @@ static void iscsi_tcp_conn_close(struct
iscsi_connection *conn)

  eprintf("Forcing release of pending task %p %" PRIx64 "\n",
  task, task->tag);
- list_del(&task->c_list);
+ list_del_init(&task->c_list);
  iscsi_free_task(task);
  }

@@ -591,6 +591,15 @@ static void iscsi_tcp_conn_close(struct
iscsi_connection *conn)
  task, task->tag, op);
  switch (op) {
  case ISCSI_OP_SCSI_CMD:
+ /*
+ * The task is in SCSI: a backing store thread can
+ * still be using the command. Freeing it here leaves
+ * that thread with a dangling scsi_cmd. Wait for the
+ * I/O completion to release it, as the loop over
+ * conn->task_list below does for the same reason.
+ */
+ if (task_in_scsi(task))
+ break;
  /*
  * We can't call iscsi_free_cmd_task for a
  * command waiting for SCSI_DATA_OUT. There
diff --git a/usr/target.c b/usr/target.c
index 35cfa9e..947cc1f 100644
--- a/usr/target.c
+++ b/usr/target.c
@@ -1317,7 +1317,8 @@ static void post_cmd_done(struct tgt_cmd_queue *q)
  if (!nexus)
  eprintf("BUG: %" PRIu64 "\n", itn_id);

- list_del(&cmd->qlist);
+ list_del_init(&cmd->qlist);
+ clear_cmd_queued(cmd);
  dprintf("perform %" PRIx64 " %x\n", cmd->tag,
  cmd->attribute);
  result = scsi_cmd_perform(nexus->host_no, cmd);
@@ -1341,7 +1342,19 @@ static void __cmd_done(struct target *target,
struct scsi_cmd *cmd)
  scsi_get_in_edtl(cmd));

  q = &cmd->dev->cmd_queue;
- q->active_cmd--;
+ if (cmd_queued(cmd)) {
+ /*
+ * The command is being destroyed while it still waits in the
+ * device queue, which the connection close path does. It was
+ * never performed, so it was never counted in active_cmd and
+ * it never blocked the queue. Take it off the queue: otherwise
+ * post_cmd_done() below performs and completes the command
+ * that is being destroyed.
+ */
+ list_del_init(&cmd->qlist);
+ clear_cmd_queued(cmd);
+ } else
+ q->active_cmd--;
  switch (cmd->attribute) {
  case MSG_ORDERED_TAG:
  case MSG_HEAD_TAG:
