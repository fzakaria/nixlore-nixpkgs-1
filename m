From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud31Packages.apps.recognize: add hash for nextcloud 31
Date: Tue, 04 Mar 2025 20:50:25 +0000
Message-ID: <387037.rc1980209486@nixpkgs.nixlore.dev>
In-Reply-To: <387037.rc1979925936@nixpkgs.nixlore.dev>
References: <387037@nixpkgs.nixlore.dev> <387037.rc1979925936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387037#discussion_r1980209486
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/apps/recognize.nix b/pkgs/servers/nextcloud/packages/apps/recognize.nix
> @@ -16,6 +16,11 @@
> [...]
> +    "31" = {
> +      version = "9.0.0";
> +      appHash = "sha256-hhHWCzaSfV41Ysuq4WXjy63mflgEsb2qdGapHE8fuA8=";
> +      modelHash = "sha256-WzK9StICup/YuRcuM575DiPYHsvXGt9CRrAoBVGbXHI=";
> +    };
>      "30" = {
>        version = "8.2.0";
>        appHash = "sha256-CAORqBdxNQ0x+xIVY2zI07jvsKHaa7eH0jpVuP0eSW4=";

Sure, but let's do it in a separate PR, removing `pkgs.nextcloud28` entirely.
