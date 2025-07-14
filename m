From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: spamassassin
Date: Mon, 14 Jul 2025 11:24:42 +0000
Message-ID: <401737.c3069121895@nixpkgs.nixlore.dev>
In-Reply-To: <401737@nixpkgs.nixlore.dev>
References: <401737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401737#issuecomment-3069121895
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the debug test output in `/tmp/nix-build-perl5.40.0-SpamAssassin-4.0.1.drv-0/build/Mail-SpamAssassin-4.0.1/t/log/spamd_ssl.p2eaB7/d.spamd_ssl/` (sorry for two messages, don't have patience for the awful Github comment editor, removed some of the sample spammy stuff):

 out.0
<pre>`
Return-Path: sb55sb55@yahoo.com
Delivery-Date: Mon, 19 Feb 2001 13:57:29 +0000
Return-Path: <sb55sb55@yahoo.com>
Delivered-To: jm@netnoteinc.com
Received: from webnote.net (mail.webnote.net [193.120.211.219])
	by mail.netnoteinc.com (Postfix) with ESMTP id 09C18114095
	for <jm7@netnoteinc.com>; Mon, 19 Feb 2001 13:57:29 +0000 (GMT)
Received: from netsvr.Internet (USR-157-050.dr.cgocable.ca [24.226.157.50] (may be forged))
	by webnote.net (8.9.3/8.9.3) with ESMTP id IAA29903
	for <jm7@netnoteinc.com>; Sun, 18 Feb 2001 08:28:16 GMT
From: sb55sb123456789@yahoo.com
Received: from R00UqS18S (max1-45.losangeles.corecomm.net [216.214.106.173]) by netsvr.Internet with SMTP (Microsoft Exchange Internet Mail Service Version 5.5.2653.13)
	id 1429NTL5; Sun, 18 Feb 2001 03:26:12 -0500
DATE: 18 Feb 01 12:29:13 AM
Message-ID: <9PS291LhupY>
Subject: There yours for FREE!
To: undisclosed-recipients:;

For tests that use this mesasge to work, it must contain spammy phrases,
the body must be at least 2048 bytes long, the first 1024 bytes of the
body must remain unchanged, the last line must remain unchanged and
the very first line of this file must remain unchanged.

Subject to those constraints you can add spammy stuff at the end of this
message as long as you add it after the first 1024 bytes of the body and
before the last line.

Some tests scripts hard code the SHA1 hash of the first 1024 bytes of this
message which is why you must not alter those first 1024 bytes.

The hash is actually calculated on the minimum of 1024 and half the length
of the body of the message, which is why the body of this message has to be
at least 2048 bytes.

Another test script checks for the first line and the last line of this file.

Enough filler, now for the spammy stuff:

...

(add any other spammy stuff here)
This must be the very last line
`</pre>
