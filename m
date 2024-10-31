From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: use 1.82.0 binary to bootstrap rustc 1.82.0
Date: Thu, 31 Oct 2024 01:09:50 +0000
Message-ID: <351028.rc1823650722@nixpkgs.nixlore.dev>
In-Reply-To: <351028.patch.4026e88664f7@nixpkgs.nixlore.dev>
References: <351028@nixpkgs.nixlore.dev> <351028.patch.4026e88664f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351028#discussion_r1823650722
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/1_82.nix b/pkgs/development/compilers/rust/1_82.nix
> @@ -103,25 +103,23 @@ import ./default.nix
>        else
>          llvmPackages_18;
>  
> -    # Note: the version MUST be one version prior to the version we're
> -    # building

It may be worth writing a similar comment here, e.g. "the version must be the same version that we're building".
