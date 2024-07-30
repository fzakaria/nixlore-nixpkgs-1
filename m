From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xar: 1.6.1 -> 498
Date: Tue, 30 Jul 2024 12:51:41 +0000
Message-ID: <329721.c2258277565@nixpkgs.nixlore.dev>
In-Reply-To: <329721@nixpkgs.nixlore.dev>
References: <329721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329721#issuecomment-2258277565
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

W.r.t. musl test failures: we need a recent version of musl for `%F` time format directive (https://git.musl-libc.org/cgit/musl/commit/src/time/strptime.c?id=fced99e93daeefb0192fd16304f978d4401d1d77). See also #229439.
I’ll add a patch to use explicit `%Y-%m-%dT%H:%M:%SZ` format instead.
