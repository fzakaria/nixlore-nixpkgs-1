From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.aarch64-multiplatform.qt5.qtsvg
Date: Sat, 25 Nov 2023 01:24:32 +0000
Message-ID: <269756.c1826177984@nixpkgs.nixlore.dev>
In-Reply-To: <269756@nixpkgs.nixlore.dev>
References: <269756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269756#issuecomment-1826177984
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caused by https://github.com/nixos/nixpkgs/commit/68cc02588d4659c77b9e5bfab7ff848c2b5248ca

@alyssais reported the issue in the pr https://github.com/NixOS/nixpkgs/pull/246022#issuecomment-1722221646

@K900 


Will be fixed by the `qtbase-setup-hook` change in https://github.com/NixOS/nixpkgs/pull/264964/commits/6399762ab870fa03a43a36d5ac55d9b560136f18
It should be possible to backport that change, but the other changes sadly will cause breakage in packages which have `strictDeps` enabled 

CC @amjoseph-nixpkgs
