From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-panel: 1.28.2 -> 1.28.4
Date: Fri, 18 Oct 2024 23:09:15 +0000
Message-ID: <349526.rc1807084476@nixpkgs.nixlore.dev>
In-Reply-To: <349526.patch.baefd488bce8@nixpkgs.nixlore.dev>
References: <349526@nixpkgs.nixlore.dev> <349526.patch.baefd488bce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349526#discussion_r1807084476
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/mate/mate-panel/default.nix b/pkgs/desktops/mate/mate-panel/default.nix
> @@ -25,11 +24,11 @@
> [...]
>    pname = "mate-panel";
> -  version = "1.28.2";
> +  version = "1.28.4";
>  
>    src = fetchurl {
>      url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
> -    sha256 = "Z4pD6DeqJxhJQgT93xm7kGzwfl2A/S4d3nRfJtKtujM=";
> +    sha256 = "AvCesDFMKsGXtvCJlQpXHNujm/0D1sOguP13JSqWiHQ=";

```suggestion
    hash = "sha256-AvCesDFMKsGXtvCJlQpXHNujm/0D1sOguP13JSqWiHQ=";
```
