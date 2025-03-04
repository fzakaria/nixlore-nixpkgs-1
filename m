From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Squid: 6.13 -> 7.0.1
Date: Tue, 04 Mar 2025 11:16:44 +0000
Message-ID: <384972.c2697164779@nixpkgs.nixlore.dev>
In-Reply-To: <384972@nixpkgs.nixlore.dev>
References: <384972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384972#issuecomment-2697164779
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/MegaManSec/Squid-Security-Audit

So most of the recent GHSA stuff comes from there.

https://github.com/MegaManSec/Squid-Security-Audit/blob/main/garbage-overflow.md
→
https://github.com/squid-cache/squid/pull/1470/files

Gopher: dropped

URN: looks like being dropped but not yet?

WHOIS: status unclear to me, to be honest
also, https://bugs.squid-cache.org/show_bug.cgi?id=5119

NTLM/Negotiate + pipelined requests — maybe unfixed?
https://github.com/MegaManSec/Squid-Security-Audit/blob/main/ntlm-negotiate-assert.md

https://github.com/MegaManSec/Squid-Security-Audit/blob/main/ipv6-assert.md
https://github.com/squid-cache/squid/commit/97bbba61a5ff8c5dfdb24fdbad1e8f3f838cb5fdWH

https://github.com/MegaManSec/Squid-Security-Audit/blob/main/ftp-fatal.md
looks like
https://github.com/squid-cache/squid/pull/1557
fixes it

Overall it feels like a few assertions remain, including possibly a rarely-Squid-crashing one?
