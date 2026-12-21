Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.52377.1797867283041367683
 for <yocto-status@lists.yoctoproject.org>;
 Mon, 21 Dec 2026 07:34:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm3 header.b=PU9huqTJ;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=LGF+DoBw;
 spf=pass (domain: pbarker.dev, ip: 103.168.172.154, mailfrom: paul@pbarker.dev)
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 389C314001F4
	for <yocto-status@lists.yoctoproject.org>; Mon, 21 Dec 2026 10:34:42 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Mon, 21 Dec 2026 10:34:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to; s=fm3; t=1797867282; x=1797953682; bh=Waf1P385nc
	5m3DjZk1prxHfeJyzvIB6hgCD2m80ilYA=; b=PU9huqTJwRPDgDO6VnNhYUJCM/
	VGoi/EVcW4ou47YHvE6V26zdWAjk3gYZ0jsQ+dRAvg5oVsr2kZBJpmJIwdoynCkQ
	6r/RsrYpRlMWEt5T05haDP0vAyRA9UoSS0fdQ3Pr2i86GIm86mTg/ridJ1Xs5sPq
	gvzLhCLZ7a4vu+QNXN2QmJWuz32EjSa3x6XEeR8yOs5CHEBnccESe5w0RBsYWXl4
	q06tWQJS7nPK1ZCSISa70+yonxcxQY1Zuw5FEuLn1hoIiHn8W2L2RHrJ5vsr84RH
	Fqjmquk8eDtDtLm/3/M3N2r1kMdZAQnT7hRu8PgHrtTiQWIiKEdsCzKGOGvQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797867282; x=1797953682; bh=Waf1P385nc5m3DjZk1prxHfeJyzvIB6hgCD
	2m80ilYA=; b=LGF+DoBw3Rxd/8yKjavKN7YkensajkWaO7D/seFW/eP02ca5y78
	+82AyqTr15JMBBaqSrsopsbtR5jjHoe+s4IP4Gy5dbYqgQvPuHrecWhjJ+JQ+OLo
	j+aYs4O3MExICpMfSyGSn4a6aIfE1jEceAsHY9ZsYS6fsmZqO57m/uIkJe4QyI+V
	ToeEkxv/KRE3uUStsxMrWErSD1+icmL4/xEp9XLQUuGFLSuPrkQiRVlzlXB4e2He
	ViMTOvPU2ind54LkdzaUb7UXkGQszfF7bP6g4b/P8ujACDCQo15i/NIp4KQHC0/j
	5fZ7tARbSXUMu1e/yhmph4hzDcq7Csqiw0Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797867282; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PHlvY3RvLXN0YXR1c0BsaXN0cy55b2N0b3Byb2plY3Qub3JnPg==;
	s=fm3:rsa-sha256:VT6MFib50DY4vkJGWFxVnHAREDM5W3RqWj7PLyQXDgY71Kv
	8yCUopurYIQbrXFwVxBTVSHNvXU4HcaiQLBgxuGS8PRS7/l26+TYjK6gazXKZ2ac
	QDJI5H5CEKnizb3ppI8l2sdJkkfnOV3x16mZqdQX7jdThaYEdQltXg7JC9LsXBlM
	8qevjP7e+yhZ0LAj7eRQ+o4vjN8pkw8Ej+MnyLoX1sdbUue85OnKnqVjTwHGS61d
	3r9hn4asGPp+bhwtw+kIBlfpzvpAJIus91NxhsS6IA+h+f5isUiXy8KTzxEhOR7w
	Gz7GmAOP+HmyZEW6bMCMPendc06Ew20WX8HrY1Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=content-transfer-encoding,content-type,date,feedback-id,from,
	message-id,mime-version,subject,to,user-agent;
Message-Instance: m=1; h=sha256:s782dYFkLDlCuyfSgt9/nPTlIoV1dWn8F9vzHuzqJgs=:Waf1P385nc5m3DjZk1prxHfeJyzvIB6hgCD2m80ilYA=;
X-ME-Sender: <xms:EUcpa1vItfZrGVzScfC04JNo8vuYK064V7w6MzBQSp9WMI2qIs5Taw>
    <xme:EUcpa8ZZJiOC-fX-1E1YUz4slX7LVoDWsiN0ZXfqMQl7ZySjSPebma27Ei77U9O3d
    N0tbwL5DfO-q3Im096aTYmdJZxIkp4eJSIVKqg7VT7aFtS7hQ8dyXOq>
X-ME-Received: <xmr:EUcpawWbSswD2MDn3sXvD4imYESK9WwadXp2W1vX0LaOY2hPRVy3ezv5lES9bqVh3iMCjjGCRDFWI0VTEcSyh1V_MA>
X-ME-Proxy-Cause: dmFkZTF1kl7Vi4tdLC61pBM2L1Ww/5JD/LofGT/J7FSqjcRbKw//4uw+YhRF9Vsqo8kq9J
    tYQ0CF6FFsopioe2RkZutgJ3CXURaPbFGjxRj+iP94Jv8YC3FMgjWXXvQKBYcYG64w1Uk4
    ldTccC/x9Ty/yKjgoGYrlWcsypBHegJ6inqcPeZmcnGZFhj6Ead3ZVcUlAoy/yVQ8/f52O
    bPgbN0ZFXt+WFgWT3voLGgX/kFEXUWLHC1JurTHtv3TauBAi+qPy/2Omqls8w4lHX//UQ5
    a660zCS4E6SdpuFA7ssUe6X3e4UcpRcgY096jc5nfI23uyFj5ekCF4tpq4TewL02SphZg7
    WBvabhB0giryCJz70SMSyTe0KnH51m6atCBV141e+++Gj2d1gWHOjouqdR2Od45Vr0Cn6U
    +7Kz8wNYJ6DzZS78tfAiwqEMt+xxEQN4ZDClAU/fyCdmDlL+V4v95SYkbxytFgOi+91OZ4
    EDbb6bEHbhG5QBXeH4XsazJQnsA3tQNny2u68rfvo/bclvbBc2JDT3V+T+IVYfg1NELvQq
    OMLSwv4E3Qy+U7erxcq5MdS72x3LqW+d+47yCFX5/dQcdXTlcJHj1H2B1/IeXroebGPjnj
    /U3fNq0xgCW7PomiQVlQAlk6k0Jhz4y6y9gf9Q+RYshU/xlloQIEUKi0biOw
X-ME-Proxy: <xmx:Ekcpa45qPt8agTTFVKMO6boVqR1w-GHAvMQOtZBai2775SZmvy7fyA>
    <xmx:Ekcpazily1voJO8hTrK57_snQNQZCMbhq0x7M6IsMO1FJqVsp7tc8g>
    <xmx:Ekcpa3egl52nA45-rTCRNEvns30kkE9zNvDcDvEIGA-27Lr62R5rUQ>
    <xmx:EkcpawdF7KfvHhJk5vTdv5bEe47ZkmiqNnHlDQXZXr4EbgzOGXYpmw>
    <xmx:Ekcpa-snxHkvS4MJ0ME__rKpN1Nrgtfufs7vaE9UVGbytzXs3S5AgKzu>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 10:34:41 -0500 (EST)
Message-ID: <7ca1ed998d60e6ac5bb8993470eca02fa63029e5.camel@pbarker.dev>
Subject: Reminder: No Yocto Project meetings until w/c 4th Jan 2027
From: Paul Barker <paul@pbarker.dev>
To: yocto@lists.yoctoproject.org, yocto-status@lists.yoctoproject.org
Date: Mon, 21 Dec 2026 15:34:40 +0000
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.52.3-0ubuntu1.1 
MIME-Version: 1.0
List-Id: <yocto-status.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-status@lists.yoctoproject.org>; Mon, 21 Dec 2026 15:34:50 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-status/message/153

Hi all,

This is a quick reminder - there will be no Yocto Project meetings this
week or next week. Regular meetings will resume week commencing 4th
January 2027.

There will also be no weekly status email over the holidays, the next
status email will be sent on Tue 5th January 2027.

In the meantime we hope you have a good break!

Best regards,

--=20
Paul Barker
