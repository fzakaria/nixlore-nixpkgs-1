From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: `allowUnreproducibleOptimizations` nixpkgs config option
Date: Tue, 03 Sep 2024 16:03:46 +0000
Message-ID: <330124.c2326896374@nixpkgs.nixlore.dev>
In-Reply-To: <330124@nixpkgs.nixlore.dev>
References: <330124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330124#issuecomment-2326896374
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure it doesn't.
It only adds `-march=native` flag:
https://github.com/NixOS/nixpkgs/blob/9c038d91edcf42ade2e4bc87a054068dbdba4f71/pkgs/stdenv/adapters.nix#L290-L300
And the `preferLocalBuild` doesn't enable PGO in cpython.
