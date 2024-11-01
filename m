From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/roundcube: add example for `database.passwordFile`
Date: Fri, 01 Nov 2024 12:11:25 +0000
Message-ID: <348166.rc1825751138@nixpkgs.nixlore.dev>
In-Reply-To: <348166.rc1825705123@nixpkgs.nixlore.dev>
References: <348166@nixpkgs.nixlore.dev> <348166.rc1825705123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348166#discussion_r1825751138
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

Ah okay.
