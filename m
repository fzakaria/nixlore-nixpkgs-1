From: "zebreus" <zebreus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_wasmer:_5.0.4_=E2=86=92_6.0.0?=
Date: Tue, 03 Jun 2025 17:29:50 +0000
Message-ID: <405782.rc2124491190@nixpkgs.nixlore.dev>
In-Reply-To: <405782.patch.df41b486d0dd@nixpkgs.nixlore.dev>
References: <405782@nixpkgs.nixlore.dev> <405782.patch.df41b486d0dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405782#discussion_r2124491190
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/wasmer/default.nix b/pkgs/development/interpreters/wasmer/default.nix
> @@ -5,26 +5,32 @@
> [...]
>    withLLVM ? true,
>    withSinglepass ? true,
>  }:
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "wasmer";
> -  version = "5.0.4";
> +  version = "6.0.0";

`6.0.1` has been released; consider updating directly to that version
