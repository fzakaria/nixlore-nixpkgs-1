From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gi-crystal: remove package
Date: Sat, 20 Apr 2024 18:21:34 +0000
Message-ID: <305484.c2067748749@nixpkgs.nixlore.dev>
In-Reply-To: <305484@nixpkgs.nixlore.dev>
References: <305484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305484#issuecomment-2067748749
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Remove `gi-crystal` package because it is useless now as we have `copyShardDeps` flag in `buildCrystalPackage` func, so `gi-crystal` works now without any patches and packaging.

I don't know whether `gi-crystal` should be considered useless. A benefit of having  `gi-crystal` is to make gi-crystal a separate derivation from the package (say `collision`) that uses gi-crystal, so we don't have to compile gi-crystal every time we build `collision`.
