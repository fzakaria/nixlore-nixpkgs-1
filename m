From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldap-cli: init at 0-unstable-2024-05-15
Date: Mon, 08 Jul 2024 19:48:21 +0000
Message-ID: <304721.rc1669200670@nixpkgs.nixlore.dev>
In-Reply-To: <304721.rc1669072230@nixpkgs.nixlore.dev>
References: <304721@nixpkgs.nixlore.dev> <304721.rc1669072230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304721#discussion_r1669200670
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/lldap-cli/package.nix b/pkgs/by-name/ll/lldap-cli/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +, gnugrep
> +, gnused
> +, jq
> +, lldap
> +, util-linux
> +}:
> +
> +resholve.mkDerivation rec {

Like other builders besides mkDerivation itself, resholve doesn't support finalAttrs yet:
- abathur/resholve#107
- #315337
