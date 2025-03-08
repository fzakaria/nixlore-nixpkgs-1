From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: update nextcloud version in example
Date: Sat, 08 Mar 2025 13:20:37 +0000
Message-ID: <387933.rc1986080702@nixpkgs.nixlore.dev>
In-Reply-To: <387933.rc1985256689@nixpkgs.nixlore.dev>
References: <387933@nixpkgs.nixlore.dev> <387933.rc1985256689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387933#discussion_r1986080702
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -309,7 +309,7 @@ in {
>        '';
>        example = literalExpression ''
>          {
> -          inherit (pkgs.nextcloud25Packages.apps) mail calendar contact;
> +          inherit (pkgs.nextcloud31Packages.apps) mail calendar contact;

It might be because I overlay the nextcloud package and don't passthru passthru.
