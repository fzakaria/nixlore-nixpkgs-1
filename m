From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] [DO NOT MERGE] Temporary Plasma 6 integration branch
Date: Thu, 23 Nov 2023 14:32:32 +0000
Message-ID: <266868.rc1403462639@nixpkgs.nixlore.dev>
In-Reply-To: <266868.patch.834c685ee558@nixpkgs.nixlore.dev>
References: <266868@nixpkgs.nixlore.dev> <266868.patch.834c685ee558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266868#discussion_r1403462639
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qca/default.nix b/pkgs/development/libraries/qca/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +let
> +  isQt6 = lib.versions.major qtbase.version == "6";
> +in stdenv.mkDerivation rec {
> +  pname = "qca";
> +  version = "2.3.7";
> +
> +  src = fetchurl {
> +    url = "http://download.kde.org/stable/qca/${version}/qca-${version}.tar.xz";

```suggestion
    url = "https://download.kde.org/stable/qca/${version}/qca-${version}.tar.xz";
```
