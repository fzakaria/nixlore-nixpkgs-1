From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stunnel: 5.73 -> 5.74
Date: Sun, 15 Dec 2024 08:37:13 +0000
Message-ID: <365078.c2543558680@nixpkgs.nixlore.dev>
In-Reply-To: <365078@nixpkgs.nixlore.dev>
References: <365078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365078#issuecomment-2543558680
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that 5.74 fixes [a bug present with default settings causing the OCSP handling to crash after the staple runs out](https://www.stunnel.org/mailman3/hyperkitty/list/stunnel-users@stunnel.org/thread/FBSUZVETORYDJDKMSDTBUHKKQWDLO3EQ/) or something alike.
Meaning all uses with a publicly signed cert (or a private OCSP responder, however unlikely) will have stunnel crash around every 7 days.

TL;DR: due to a bugfix in this release a backport to 24.11 would definitely be appreciated.
