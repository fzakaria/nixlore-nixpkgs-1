From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keycloak: add themeDevMode feature
Date: Sun, 23 Jun 2024 13:28:43 +0000
Message-ID: <321835.rc1650076379@nixpkgs.nixlore.dev>
In-Reply-To: <321835.patch.2a63d4200ce1@nixpkgs.nixlore.dev>
References: <321835@nixpkgs.nixlore.dev> <321835.patch.2a63d4200ce1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321835#discussion_r1650076379
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
> @@ -272,6 +265,25 @@ in
>          '';
>        };
>  
> +      themeDevMode = {

IMHO something like `disableThemeCache` is more suitable? Since it's only several config options used by a small number of developers, adding some instructions to `nixos/modules/services/web-apps/keycloak.md` might also be enough.
