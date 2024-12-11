From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simple-live-app: init at 1.7.5
Date: Wed, 11 Dec 2024 17:56:38 +0000
Message-ID: <360620.rc1880661031@nixpkgs.nixlore.dev>
In-Reply-To: <360620@nixpkgs.nixlore.dev>
References: <360620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360620#discussion_r1880661031
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simple_live_app/package.nix b/pkgs/by-name/si/simple_live_app/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +  libvdpau,
> +  pkg-config,
> +  makeDesktopItem,
> +  wrapGAppsHook3,
> +  copyDesktopItems,
> +}:
> +flutter324.buildFlutterApplication rec {
> +  pname = "simple_live_app";

```suggestion
  pname = "simple-live-app";
```
