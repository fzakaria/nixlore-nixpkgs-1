From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/roundcube: add example for `database.passwordFile`
Date: Fri, 01 Nov 2024 11:06:45 +0000
Message-ID: <348166.rc1825705123@nixpkgs.nixlore.dev>
In-Reply-To: <348166.patch.7467f7d59f13@nixpkgs.nixlore.dev>
References: <348166@nixpkgs.nixlore.dev> <348166.patch.7467f7d59f13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348166#discussion_r1825705123
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
> @@ -55,7 +55,12 @@ in
>          default = "";
>        };
>        passwordFile = lib.mkOption {
> -        type = lib.types.str;
> +        type = lib.types.path;

You changed the type to path, so you have to update the usage below too.
