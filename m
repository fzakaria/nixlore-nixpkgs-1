From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: update nextcloud version in example
Date: Fri, 07 Mar 2025 19:22:49 +0000
Message-ID: <387933.rc1985576154@nixpkgs.nixlore.dev>
In-Reply-To: <387933.rc1985256689@nixpkgs.nixlore.dev>
References: <387933@nixpkgs.nixlore.dev> <387933.rc1985256689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387933#discussion_r1985576154
X-GitHub-Login: Aleksanaa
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

oh, `passthru.packages`. Even longer.
