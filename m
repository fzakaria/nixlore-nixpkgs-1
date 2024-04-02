From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis-bin: init at 5.0.0
Date: Tue, 02 Apr 2024 19:24:28 +0000
Message-ID: <296679.rc1548483553@nixpkgs.nixlore.dev>
In-Reply-To: <296679.rc1548445446@nixpkgs.nixlore.dev>
References: <296679@nixpkgs.nixlore.dev> <296679.rc1548445446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296679#discussion_r1548483553
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/ocis-bin/package.nix b/pkgs/by-name/oc/ocis-bin/package.nix
> @@ -0,0 +1,56 @@
> +{
> +  fetchurl,
> +  lib,
> +  stdenv,
> +  autoPatchelfHook
> +}:
> +
> +stdenv.mkDerivation rec {

Done.
