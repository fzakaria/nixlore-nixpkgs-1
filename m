From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc14: 14-20241116 -> 14.2.1.20250322
Date: Tue, 01 Apr 2025 08:06:24 +0000
Message-ID: <393857.c2768531383@nixpkgs.nixlore.dev>
In-Reply-To: <393857@nixpkgs.nixlore.dev>
References: <393857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393857#issuecomment-2768531383
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably because the test was skipped on ofborg:

```
acl.sh: skipped test: This test requires a local user named bin.
SKIP: tests/ls/acl.sh
```
