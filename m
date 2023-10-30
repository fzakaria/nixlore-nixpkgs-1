From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maptool: fix JS (extract application JARs from package)
Date: Mon, 30 Oct 2023 13:54:49 +0000
Message-ID: <262650.rc1376263062@nixpkgs.nixlore.dev>
In-Reply-To: <262650.patch.d768bf69a1ee@nixpkgs.nixlore.dev>
References: <262650@nixpkgs.nixlore.dev> <262650.patch.d768bf69a1ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262650#discussion_r1376263062
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/maptool/default.nix b/pkgs/games/maptool/default.nix
> @@ -13,15 +13,10 @@
> [...]
> -    url = "${repoBase}/releases/download/${version}/MapTool-${version}.jar";
> -    hash = "sha256-14ULI1OAk0V4DqiL5IF7DK6pw0NRfmU+omrFP72PblA=";
> -  };
> -
> -  icon = fetchurl {
> -    url = "https://raw.githubusercontent.com/RPTools/${pname}/${version}/package/linux/MapTool.png";
> -    hash = "sha256-xkVYjMprTanHu8r4b9PHORI8E1aJp+9KDSP5mqCE8ew=";
> +    url = "${repoBase}/releases/download/${version}/maptool-${version}-x86_64.pkg.tar.zst";

```suggestion
    url = "https://github.com/RPTools/maptool/releases/download/${version}/maptool-${version}-x86_64.pkg.tar.zst";
```
