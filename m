From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmpc: add missing desktop file
Date: Fri, 09 Feb 2024 23:51:02 +0000
Message-ID: <287596.rc1484897994@nixpkgs.nixlore.dev>
In-Reply-To: <287596.patch.4f9d00dc4c37@nixpkgs.nixlore.dev>
References: <287596@nixpkgs.nixlore.dev> <287596.patch.4f9d00dc4c37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287596#discussion_r1484897994
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gmpc/default.nix b/pkgs/applications/audio/gmpc/default.nix
> @@ -56,6 +67,17 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "gmpc";
> +      exec = "gmpc";
> +      icon = "gmpc";
> +      comment = "GUI client for mpd.";

nit:

```suggestion
      comment = "GUI client for mpd";
```
