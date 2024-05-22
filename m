From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldap-cli: init at 0-unstable-2024-05-15
Date: Wed, 22 May 2024 04:39:13 +0000
Message-ID: <304721.rc1609246499@nixpkgs.nixlore.dev>
In-Reply-To: <304721.rc1608853866@nixpkgs.nixlore.dev>
References: <304721@nixpkgs.nixlore.dev> <304721.rc1608853866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304721#discussion_r1609246499
X-GitHub-Login: ibizaman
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

FWIW I based this upon other packages that has this. But you're right, upon re-review, this makes no sense.
