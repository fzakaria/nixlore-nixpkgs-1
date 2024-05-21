From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldap-cli: init at 0-unstable-2024-05-15
Date: Tue, 21 May 2024 19:26:31 +0000
Message-ID: <304721.rc1608853866@nixpkgs.nixlore.dev>
In-Reply-To: <304721.patch.7041e60248e5@nixpkgs.nixlore.dev>
References: <304721@nixpkgs.nixlore.dev> <304721.patch.7041e60248e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304721#discussion_r1608853866
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/lldap-cli/package.nix b/pkgs/by-name/ll/lldap-cli/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +, curl
> +, jq
> +, makeWrapper
> +, lldap
> +, util-linux
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: rec {

Why is there a `rec` alongside `finalAttrs`?
