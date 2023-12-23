From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] autoconf: 2.71 -> 2.72
Date: Sat, 23 Dec 2023 20:05:06 +0000
Message-ID: <276343.c1868361743@nixpkgs.nixlore.dev>
In-Reply-To: <276343@nixpkgs.nixlore.dev>
References: <276343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276343#issuecomment-1868361743
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ended up being at least `editline` deficiency. A few pending fixes before `autoconf` can be flipped by default o `2.72`:

- [x] `editline`: https://github.com/NixOS/nixpkgs/pull/276361
- [x] `_0verkill`: https://github.com/NixOS/nixpkgs/pull/276459
- [x] `libsidplayfp`: https://github.com/NixOS/nixpkgs/pull/276687
- [x] `fwknop`: https://github.com/NixOS/nixpkgs/pull/276757
- [x] `synfig`: https://github.com/NixOS/nixpkgs/pull/276758
- [x] `firebird`: use held back `autoconf-2.71`
- [x] `python3Packages.awslambdaric`: use held back `autoconf-2.71`
- [x] `sidplayfp`: https://github.com/NixOS/nixpkgs/pull/280480
