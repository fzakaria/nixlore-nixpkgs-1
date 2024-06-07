From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Treewide cleanup meta description
Date: Fri, 07 Jun 2024 16:36:33 +0000
Message-ID: <317959.rc1631455465@nixpkgs.nixlore.dev>
In-Reply-To: <317959.r2104964559@nixpkgs.nixlore.dev>
References: <317959@nixpkgs.nixlore.dev> <317959.r2104964559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317959#discussion_r1631455465
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/open-music-kontrollers/router.nix b/pkgs/applications/audio/open-music-kontrollers/router.nix
> @@ -7,5 +7,5 @@ callPackage ./generic.nix (args // rec {
>    url = "https://git.open-music-kontrollers.ch/lv2/${pname}.lv2/snapshot/${pname}.lv2-7d754dd64c540d40b828166401617715dc235ca3.tar.xz";
>    sha256 = "sha256-LjaW5Xdxfjzd6IJ2ptHzmHt7fhU1HQo7ubZ4USVqRE8=";
>  
> -  description = "An atom/audio/CV router LV2 plugin bundle";
> +  description = "Atom/audio/CV router LV2 plugin bundle";

```suggestion
  description = "Atom/Audio/CV router LV2 plugin bundle";
```
