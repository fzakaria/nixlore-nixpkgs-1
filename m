From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: generating completion/manual by running compiled program breaks cross compilation
Date: Wed, 10 Jul 2024 05:14:58 +0000
Message-ID: <308283.c2219577924@nixpkgs.nixlore.dev>
In-Reply-To: <308283@nixpkgs.nixlore.dev>
References: <308283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308283#issuecomment-2219577924
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One more "uuuh" I noticed is that so far, without the check, builds like `github:NixOS/nixpkgs/nixpkgs-24.05#pkgsCross.aarch64-multiplatform.qrtool` would succeed both on hosts with and without the [qemu-binfmt](https://search.nixos.org/options?channel=24.05&show=boot.binfmt.emulatedSystems&from=0&size=50&sort=relevance&type=packages&query=boot.binfmt.emulatedSystems) setup, but produce different results.

What do you think of https://github.com/NixOS/nixpkgs/pull/308055#discussion_r1586598623? It's more complicated but won't have this problem
