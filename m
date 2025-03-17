From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/searx: add option for favicons settings
Date: Mon, 17 Mar 2025 12:34:14 +0000
Message-ID: <389428.rc1998635501@nixpkgs.nixlore.dev>
In-Reply-To: <389428.rc1998620415@nixpkgs.nixlore.dev>
References: <389428@nixpkgs.nixlore.dev> <389428.rc1998620415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389428#discussion_r1998635501
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
> @@ -143,6 +144,35 @@ in
> [...]
> +        type = types.attrsOf settingType;
> +        default = { };
> +        example = literalExpression ''
> +          {
> +            favicons = {
> +              cfg_schema = 1;
> +              cache = {
> +                db_url = "/run/searx/faviconcache.db";

Ooh thank you !!!
