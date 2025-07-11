From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: add option experimentalFeatures
Date: Fri, 11 Jul 2025 10:34:22 +0000
Message-ID: <423892.rc2200351791@nixpkgs.nixlore.dev>
In-Reply-To: <423892.patch.dbba792d098a@nixpkgs.nixlore.dev>
References: <423892@nixpkgs.nixlore.dev> <423892.patch.dbba792d098a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423892#discussion_r2200351791
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -766,6 +769,19 @@ in
>            '';
>          };
>        };
> +
> +      experimentalFeatures = lib.mkOption {
> +        description = ''

Sadly there seems to be no doc about those values.
