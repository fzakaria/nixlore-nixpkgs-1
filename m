From: "b-fein" <b-fein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gentium: 6.200 -> 7.000
Date: Thu, 05 Jun 2025 17:16:31 +0000
Message-ID: <414001.rc2129422403@nixpkgs.nixlore.dev>
In-Reply-To: <414001.rc2129161962@nixpkgs.nixlore.dev>
References: <414001@nixpkgs.nixlore.dev> <414001.rc2129161962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414001#discussion_r2129422403
X-GitHub-Login: b-fein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gentium-book/package.nix b/pkgs/by-name/ge/gentium-book/package.nix
> @@ -0,0 +1,53 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchzip,
> +}:
> +
> +stdenvNoCC.mkDerivation rec {

Fixed
