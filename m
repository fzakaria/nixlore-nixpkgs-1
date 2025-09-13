From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dn42-cacert: init at 0-unstable-2016-01-16
Date: Sat, 13 Sep 2025 07:31:10 +0000
Message-ID: <415051.rc2346008055@nixpkgs.nixlore.dev>
In-Reply-To: <415051.patch.ade3f11ee482@nixpkgs.nixlore.dev>
References: <415051@nixpkgs.nixlore.dev> <415051.patch.ade3f11ee482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415051#discussion_r2346008055
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dn42-cacert/package.nix b/pkgs/by-name/dn/dn42-cacert/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  lib,
> +  stdenvNoCC,
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "dn42-cacert";
> +
> +  # check root-ca.crt in https://ca.dn42.us/crt/

This link is dead. Just remove it and refer to homepage
