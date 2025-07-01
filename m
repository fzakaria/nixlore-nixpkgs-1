From: "eliasnaur" <eliasnaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.37.0 -> 0.39.0
Date: Tue, 01 Jul 2025 12:18:11 +0000
Message-ID: <420463.rc2177457894@nixpkgs.nixlore.dev>
In-Reply-To: <420463.patch.d7d09402b308@nixpkgs.nixlore.dev>
References: <420463@nixpkgs.nixlore.dev> <420463.patch.d7d09402b308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420463#discussion_r2177457894
X-GitHub-Login: eliasnaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinygo/package.nix b/pkgs/by-name/ti/tinygo/package.nix
> @@ -4,7 +4,7 @@
>    buildGoModule,
>    fetchFromGitHub,
>    makeWrapper,
> -  llvmPackages,
> +  llvmPackages_20,

Using a newer LLVM is nice, but the hardcoded version is not. Does TinyGo 0.38.0 require LLVM 20? AFAIK, TinyGo runs fine with earlier LLVMs.
