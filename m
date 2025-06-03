From: "zebreus" <zebreus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_wasmer:_5.0.4_=E2=86=92_6.0.0?=
Date: Tue, 03 Jun 2025 16:39:39 +0000
Message-ID: <405782.rc2124400434@nixpkgs.nixlore.dev>
In-Reply-To: <405782.patch.df41b486d0dd@nixpkgs.nixlore.dev>
References: <405782@nixpkgs.nixlore.dev> <405782.patch.df41b486d0dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405782#discussion_r2124400434
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16751,6 +16751,7 @@ with pkgs;
>  
>    wasmer = callPackage ../development/interpreters/wasmer {
>      llvmPackages = llvmPackages_18;
> +    make = pkgs.make;

There is no `pkgs.make`. Maybe you meant `gnumake`
