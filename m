From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] oncall: init at 2.1.7; nixos/oncall: init
Date: Tue, 11 Mar 2025 13:55:27 +0000
Message-ID: <388723.rc1989334105@nixpkgs.nixlore.dev>
In-Reply-To: <388723.patch.ce6e5f037a83@nixpkgs.nixlore.dev>
References: <388723@nixpkgs.nixlore.dev> <388723.patch.ce6e5f037a83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388723#discussion_r1989334105
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/oncall.nix b/nixos/modules/services/web-apps/oncall.nix
> @@ -0,0 +1,83 @@
> [...]
> +      example = lib.literalExpression ''
> +        {
> +          EINTOPF_ADDR = ":1234";
> +          EINTOPF_ADMIN_EMAIL = "admin@example.org";
> +          EINTOPF_TIMEZONE = "Europe/Berlin";
> +        }
> +      '';
> +    };

unused, or copied over from another module?
