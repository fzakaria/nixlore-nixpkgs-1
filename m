From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cura-appimage: init at 5.9.0
Date: Wed, 22 Jan 2025 09:48:09 +0000
Message-ID: <372614.rc1925017840@nixpkgs.nixlore.dev>
In-Reply-To: <372614.patch.d7e2aa02b98b@nixpkgs.nixlore.dev>
References: <372614@nixpkgs.nixlore.dev> <372614.patch.d7e2aa02b98b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372614#discussion_r1925017840
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cura-appimage/package.nix b/pkgs/by-name/cu/cura-appimage/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +  stdenvNoCC,
> +  fetchurl,
> +  writeScriptBin,
> +  appimageTools,
> +  copyDesktopItems,
> +  makeDesktopItem,
> +  nix-update-script,
> +  wrapGAppsHook,

```suggestion
  wrapGAppsHook3,
```
Shouldn't use aliases in package definitions.
LGTM otherwise
