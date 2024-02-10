From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] abduco: add bug/feature patches, add mirror
Date: Sat, 10 Feb 2024 13:32:36 +0000
Message-ID: <286124.rc1485110986@nixpkgs.nixlore.dev>
In-Reply-To: <286124.patch.f0ccbfb33109@nixpkgs.nixlore.dev>
References: <286124@nixpkgs.nixlore.dev> <286124.patch.f0ccbfb33109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286124#discussion_r1485110986
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/abduco/default.nix b/pkgs/tools/misc/abduco/default.nix
> @@ -1,14 +1,20 @@
> [...]
> +let
> +  name = "abduco";
> +  owner = "martanne";
> +  rev = "8c32909a159aaa9484c82b71f05b7a73321eb491";
> +in
> +stdenv.mkDerivation {
> +  pname = name;
>    version = "2020-04-30";

This should have an unstable prefix
