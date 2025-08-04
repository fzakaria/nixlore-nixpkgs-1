From: "icetan" <icetan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forge-mtg: 1.6.65 -> 2.0.05
Date: Mon, 04 Aug 2025 09:18:26 +0000
Message-ID: <420657.rc2250903831@nixpkgs.nixlore.dev>
In-Reply-To: <420657.patch.b7609ba68d22@nixpkgs.nixlore.dev>
References: <420657@nixpkgs.nixlore.dev> <420657.patch.b7609ba68d22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420657#discussion_r2250903831
X-GitHub-Login: icetan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forge-mtg/package.nix b/pkgs/by-name/fo/forge-mtg/package.nix
> @@ -6,31 +6,70 @@
>    maven,
>    makeWrapper,
>    openjdk,
> +  libGL,
> +  makeDesktopItem,
> +  imagemagick,

Import update script.

```suggestion
  imagemagick,
  nix-update-script,
```
