From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python312Packages.nose: fix, use pep517 builder
Date: Tue, 09 Jul 2024 21:41:39 +0000
Message-ID: <325935.c2218778519@nixpkgs.nixlore.dev>
In-Reply-To: <325935@nixpkgs.nixlore.dev>
References: <325935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325935#issuecomment-2218778519
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, that's a good question. The answer is unfortunately unclear.

It turns out the GitHub repository for aports is just a mirror, so I probably need to switch the fetchpatch2 URLs again. But that said, the license situation for aports is unclear.

https://gitlab.alpinelinux.org/alpine/aports/-/issues/9074

So maybe we can't use Alpine Linux's patches :/

That said, the patches are fairly trivial. I was working on my own version of this before I pulled in the Alpine patches. I guess I'd better switch back to doing that?
