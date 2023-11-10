From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corefonts: fix macOS build
Date: Fri, 10 Nov 2023 10:31:04 +0000
Message-ID: <265716.rc1389220493@nixpkgs.nixlore.dev>
In-Reply-To: <265716.patch.54cf6849c9e8@nixpkgs.nixlore.dev>
References: <265716@nixpkgs.nixlore.dev> <265716.patch.54cf6849c9e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265716#discussion_r1389220493
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/corefonts/default.nix b/pkgs/data/fonts/corefonts/default.nix
> @@ -65,11 +70,13 @@ stdenv.mkDerivation {
> [...]
> +    mv verdana.ttf       Verdana.ttf.tmp
> +    mv Verdana.ttf.tmp   Verdana.ttf
>      mv verdanab.ttf  Verdana_Bold.ttf
>      mv verdanai.ttf  Verdana_Italic.ttf
>      mv verdanaz.ttf  Verdana_Bold_Italic.ttf
> -    mv webdings.ttf  Webdings.ttf
> +    mv webdings.ttf      Webdings.ttf.tmp
> +    mv Webdings.ttf.tmp  Webdings.ttf

```suggestion
    mv webdings.ttf  Webdings.ttf.tmp
    mv Webdings.ttf.tmp Webdings.ttf
```
