From: "thenhnn" <thenhnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/filesender: init
Date: Wed, 22 May 2024 07:45:44 +0000
Message-ID: <313473.rc1609461338@nixpkgs.nixlore.dev>
In-Reply-To: <313473.rc1609360215@nixpkgs.nixlore.dev>
References: <313473@nixpkgs.nixlore.dev> <313473.rc1609360215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313473#discussion_r1609461338
X-GitHub-Login: thenhnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filesender/package.nix b/pkgs/by-name/fi/filesender/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  lib,
> +  nixosTests,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "filesender";
> +  version = "2.48";
> +
> +  src = fetchFromGitHub {

Looks like it's only for development and tests. I'm not sure tho.
