From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 24.3.2 -> 24.3.3
Date: Fri, 03 Jan 2025 19:14:42 +0000
Message-ID: <370696.rc1902088256@nixpkgs.nixlore.dev>
In-Reply-To: <370696.patch.22ed6be32516@nixpkgs.nixlore.dev>
References: <370696@nixpkgs.nixlore.dev> <370696.patch.22ed6be32516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370696#discussion_r1902088256
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/gbm.nix b/pkgs/development/libraries/mesa/gbm.nix
> @@ -15,9 +15,19 @@
>  let
>    common = import ./common.nix { inherit lib fetchFromGitLab; };
>  in
> -stdenv.mkDerivation {
> +stdenv.mkDerivation rec {

Also, `finalAttrs`?
