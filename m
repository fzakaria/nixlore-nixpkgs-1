From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qbe: 1.1 -> 1.2
Date: Sat, 17 Feb 2024 16:37:11 +0000
Message-ID: <289276.c1950251584@nixpkgs.nixlore.dev>
In-Reply-To: <289276@nixpkgs.nixlore.dev>
References: <289276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289276#issuecomment-1950251584
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `cannot open '/tmp/qbe.zzzz.s'`

I guess it hardcodes /tmp when it should use $TMPDIR instead. Would be nice to fix, since 1.1 does build on x86_64-darwin
