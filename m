Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797226888;
	b=CfBIprFwQBNMlNaDk+TQk8u2LWICtNOIPye6rTDKBAs5fh9KfV1x7qbNr+hETI/Aw60w
	 L/sJR9kS/4Cpks7TBzlT5zD3UdAogiNGIf1BqeXcAL5Rv2bgbq42w+jkzWv4jX1AHI6Pa
	 msnd/T4eTAi+c6uvmqI+rRf97XlDzG239uemTuApKeiiS70CgIPF5QeXzE1GcKdLrZXUk
	 jqLp0m2eNVJJNVFAOlXhze9ojGWcOu9eH4kUcMbBcfh69Iv8b7HLxrNcUf1xG6eAKRBb5
	 2wx5oA/8FLtH9Am7d53YyXByYlAb+XPAFowPu1KrjhhLqkIC0oEXJY7VjGaTuyoMyfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797226888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:MIME-Version:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=hYjGYCF0YysJLTKbc/QtcuTi6jkr3L4Pa5/OClM8XtM=;
	b=XHEXaoYsTo0xXi96U9E6Y62Xc8Szy54SBNuiwwYG2M4xNBgxwXVdNP/Q14q8DnHjahRc
	 nu2MHmQd8uH0xPrmte7+jvLcu4xEWeHyR22WGR0DWkWtP8iFPjgF3nJ9Ac1uvFCf+hsCc
	 88Qvb2TdU1zsNMlgmgNHAvsSOHsf7M5CkMPqGtrMCnP8fYiKXBfVrenNpka3KF5gqGWd3
	 tHgx4vF9dDjEH7hGN3lkuVCA/pRfgADWoAXp8uMph3XdS4qpbC/gUc+9CvMqPkSXl8aB/
	 3gCKDT0nAeuekGbYAEVhOlFNcBI2FFhDAinv8RsreiLhiLv5cF1d5c5kwDNLrdKnu2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HYuCRK6h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC1E606A31D
	for <stgt@vger.kernel.org>; Mon, 14 Dec 2026 05:41:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DC1E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HYuCRK6h
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b589050416so4001888c88.0
        for <stgt@vger.kernel.org>; Sun, 13 Dec 2026 21:41:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797226887; cv=none;
        d=google.com; s=arc-20260327;
        b=eJ3GOpgoIWoL9/2xpD7ZDEPrPXY+5b5zpGoJYhRnTHhzh6PH8WcF5BsJAygqOHW9g4
         Z3FyKvZTTHt31qEBxuKCnhG1tO3g72AgBWuVwP8Uig+O/DPU6UK7+tsPt/SVK5oW5iMM
         vRU3nwwA4/7colLj/VDHKvj3PR6+H6P4Tfq5YRNrzpjLvkgLjdnokHcjU7O9wQgMhMS/
         5w4JJddVBeoxnw5N4bCTqvDDpX8r9CDYMqnnjxs8ALdapxrDutKS7DjpNwtOGAvfFdoN
         ghYqXBnTIAYuSI86Js00rz8rt4Qs0Xnx8x/XixUEAXVmx8VGwhK1H42dTQjR1hjDNA7e
         797A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=hYjGYCF0YysJLTKbc/QtcuTi6jkr3L4Pa5/OClM8XtM=;
        fh=/uiNFqN8+q67n2ZNml7ZcLbYU3cDOdvpS4+nRDFxycU=;
        b=sEK448RbaoDimFdleujsPHYKa97TANUsU61irBItrpGRwfcyXMmkSBQbSOK0yyukOs
         fkiqlrAXmYChAX/BxLDNthgR0FqzqTrToZnVykI4e8GTUWamWHIZYBlO/LhAIBc3AoE1
         NBPxSOcixyCc8y3xoLV4XcaLJoUyIwp/41oOO27aL/gL7jCB4DGwlbUjGwjfbcSDdYDZ
         zdH+DhYWRlLZja53zdX8xdMB+TtCx3tNfvTZ3RmdcQd8IvxoCh1hbCiM6udBGChWEFsC
         Ts1YUHkKQT3UHj+ZcG1fxj3EspkT9nY0KmppBs0dOP1lpyCktAq8d+PQJ5+mmKkk0XwG
         9ZrA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797226887; x=1797831687; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:mime-version:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=hYjGYCF0YysJLTKbc/QtcuTi6jkr3L4Pa5/OClM8XtM=;
        b=HYuCRK6hIdWDSyeyFzCuVK+y2u9RwSIA/AbSM7LcZH8SZW5RHKMzeVUyRicLHon5Tb
         gdtAjmLK6GwZlEB3Dbwh9hpro0C3ujq3t5HyUW3UO8qCoc5cx+CHJGnJC+PPNy+WI2CI
         9+fd6XubdX9bLQ1w+Dyyf5QF7f7NQ03IB9097eOuv7umwRkgIdAqtWbF//SgZPViuSmb
         DNNiixmdoUb4A7L78VFBxAv/DseB+CpXOhejcwDGBkDvyRQlrVuKeRHTcPgE0ecBCdVF
         GGWo+xTWHuvd9K0CosxG1qWYDVB44VQyVHd/aueHn/jzUuGQvXZzRP3dMEYiA76AYAWF
         BpRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797226887; x=1797831687;
        h=content-type:to:subject:message-id:date:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hYjGYCF0YysJLTKbc/QtcuTi6jkr3L4Pa5/OClM8XtM=;
        b=Ypo3vBWIf0daHZVrh30Tdg6cPXxweLXAgd8w/+NTOeWfHTMZAr0raqaFbrgKWf7+/5
         516H1lFaQH4JYW6cl3c7YW6TghSrbSw9BrONMpaM3Row31eb7llV0WNWTTmezShzHzVv
         KbJ1DMvJmU2JfxjAL4JaR4lfYkSCk2FtJhYBrm8W7chy9RzugCPD2eQVH57ZKfAhyZAi
         0ufZDrzfGYRp4yLGTElFZmaMeIpMdx9Wb6HDTgavtlDUxXROuVUOkr9VSDO1AvlvvDp6
         brSpEQbS5WxhloAm7dImxjyMHaa5m2F9b8SifNLwRhZwX0iOgHMsf37xsBTaDcuent5f
         nOTg==
X-Gm-Message-State: APuU4Z9+Rum4FPk7tozZFse5M0+gRTcuaJNJCtNKHBwTeJNRz+MbpJIe
	GxVGlGyZGVFJqV6trlOFAFHw/dS/ml4GLZG09hHceCHQI72xnyOH205/UlMP8C3JNXeF9FA0o0N
	mXci9j93uC2JgvmASIGY9L2Z4zPliJptjFqtaKQI=
X-Gm-Gg: AZFdTZczwJzc7elWFUSFGCy1LT/Kzp9bwJJPj75CutZnXQwz2MRVCAQ8C/1bgfXgBVi
	2xPHwonP0RStj+of6tEEZ9yvsHG3I3PVRnBN2olf80DXcKo5z9B/GxoV8wKLjNkzCj8cOvywOA0
	4ryuvNI5TpXdh4sXpZWfbUh+nFIdoe+yia6jm4nXZUXznn2oGOJ/5GdXdm6uya26OjB4hrgU4ad
	e8xjj1uTCXgArbHGH5fOlxcH1I7g8mNN55XWVFk/j/mwJdgAHX4aXQu2z2gFt/Hz9uxoMHXA82f
	smi37vs6Fy9PilwkgoENOBzYpOFHHx3UoHyeTAzU+cfqb7ONQnE/RbTdririSRD0mP4EA521b3I
	cuMOp1OHNMDoDLruBikNXGgO4FAgXmz49z/M0r/BqTfbYgi7UK+aq5LsQQyNNGwQRJ6exoMD+xV
	lrTbw6kYz57Q7asgnMeK4M+8IRyw==
X-Received: by 2002:a05:701a:ccc9:20b0:1b3:b3de:9228 with SMTP id
 a92af1059eb24-1b62530b74amr3487497c88.8.1797226886718; Sun, 13 Dec 2026
 21:41:26 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 13 Dec 2026 23:41:26 -0600
From: Uphold Justice <justiceupholdyqm@gmail.com>
X-Mailing-List: stgt@vger.kernel.org
List-Id: <stgt.vger.kernel.org>
List-Post: <mailto:stgt@vger.kernel.org>
List-Help: <mailto:stgt+help@vger.kernel.org>
List-Subscribe: <mailto:stgt+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stgt+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stgt+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 23:41:26 -0600
X-Gm-Features: Aa3M54qnEs5kQlgSUpYCJpKcWwsRge_SfnVoM-71ZZOMrzNgiXb_jUOglt8OWFM
Message-ID: <CA+TLk-7s2sa=M10vm-wOOsp2Kb63oCpNmZexMKsrxQR20srJpg@mail.gmail.com>
Subject: tgt: COMPARE AND WRITE block count is truncated to 8 bits
To: stgt@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

tgt's SCSI CDB parser reads only the least significant byte of the
COMPARE AND WRITE block count.

SBC-3 defines COMPARE AND WRITE (opcode 0x89) as:

  byte 0      OPERATION CODE (0x89)
  bytes 2-9   LOGICAL BLOCK ADDRESS (64-bit)
  bytes 10-13 NUMBER OF LOGICAL BLOCKS (32-bit big-endian)
  byte 14     GROUP NUMBER
  byte 15     CONTROL

usr/scsi.c:scsi_rw_count() reads only byte 13:

    case COMPARE_AND_WRITE:
        cnt = (uint32_t)scb[13];
        break;

scsi_rw_offset() correctly reads the 8-byte LBA for the same opcode,
and READ_16/WRITE_16 read all four count bytes, so the missing three
bytes are clearly the block count.

A harness calling the real scsi_rw_count() from usr/scsi.c on tgt git
c075f88 gives:

    COMPARE_AND_WRITE  count=255        actual=255
    COMPARE_AND_WRITE  count=256        actual=0    <-- MISMATCH
    COMPARE_AND_WRITE  count=257        actual=1    <-- MISMATCH
    COMPARE_AND_WRITE  count=0x01020304 actual=4    <-- MISMATCH
    READ_16            count=256        actual=256
    READ_16            count=0x01020304 actual=16909060

Impact: usr/sbc.c converts the count to bytes with

    cmd->tl = tl << cmd->dev->logical_blk_shift;

and the COMPARE AND WRITE backends compare cmd->tl against EDTL/2.
For count >= 256 the count is truncated, the check fails, and the
target returns ILLEGAL_REQUEST, so valid large compare-and-write
commands fail. If an initiator sets EDTL to match the truncated count,
the backend performs fewer blocks than requested. This is a
correctness/data-integrity bug, not a memory-safety issue; cmd->tl
only becomes smaller than the requested byte count.

Proposed fix: read all four bytes, for example

    cnt = get_unaligned_be32(&scb[10]);

or the explicit shifts. Please also add a unit test covering 255, 256,
0x01020304. The existing static test CDB in usr/scsi.c uses count 0xff,
which is why the bug is not exercised today.

I used AI assistance to identify this issue; the harness output above
is from running the real function, not from a mock. I am not subscribed
to the list, so please Cc me on replies.

Thanks,
Hanyang Zhou
