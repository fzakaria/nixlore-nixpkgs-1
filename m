From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler-utils: rename from poppler_utils
Date: Thu, 27 Feb 2025 18:35:26 +0000
Message-ID: <385503.rc1974139681@nixpkgs.nixlore.dev>
In-Reply-To: <385503.patch.a2f3625d9912@nixpkgs.nixlore.dev>
References: <385503@nixpkgs.nixlore.dev> <385503.patch.a2f3625d9912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385503#discussion_r1974139681
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mediagoblin.nix b/nixos/modules/services/web-apps/mediagoblin.nix
> @@ -220,7 +220,8 @@ in
>              '';
>              locations = {
>                "/".proxyPass = "http://127.0.0.1:${toString cfg.paste.port}";
> -              "/mgoblin_static/".alias = "${finalPackage}/${finalPackage.python.sitePackages}/mediagoblin/static/";
> +              "/mgoblin_static/".alias =

That new formatter .....
