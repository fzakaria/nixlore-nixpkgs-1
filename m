From: "felixzieger" <felixzieger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] strfry: init at 1.0.4
Date: Thu, 27 Mar 2025 08:35:40 +0000
Message-ID: <385587.rc2015953481@nixpkgs.nixlore.dev>
In-Reply-To: <385587.rc2013565821@nixpkgs.nixlore.dev>
References: <385587@nixpkgs.nixlore.dev> <385587.rc2013565821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385587#discussion_r2015953481
X-GitHub-Login: felixzieger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/strfry.nix b/nixos/modules/services/web-apps/strfry.nix
> @@ -0,0 +1,175 @@
> [...]
> +      default = "/var/lib/strfry";
> +      description = "Directory for DB files.";
> +    };
> +
> +    settings = lib.mkOption {
> +      type = lib.types.attrsOf (lib.types.anything);
> +      default = { };
> +      apply = lib.mergeAttrs defaultConfig;

Good catch, thanks!
