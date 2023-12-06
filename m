From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go: 1.21.4 -> 1.21.5, go_1_20: 1.20.11 -> 1.20.12
Date: Wed, 06 Dec 2023 06:11:50 +0000
Message-ID: <272362.rc1416722743@nixpkgs.nixlore.dev>
In-Reply-To: <272362.rc1416591418@nixpkgs.nixlore.dev>
References: <272362@nixpkgs.nixlore.dev> <272362.rc1416591418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272362#discussion_r1416722743
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.20.nix b/pkgs/development/compilers/go/1.20.nix
> @@ -46,11 +46,11 @@ let
>  in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "go";
> -  version = "1.20.11";
> +  version = "1.20.12";

(You can still do that later, even though this PR goes staging-next.)
