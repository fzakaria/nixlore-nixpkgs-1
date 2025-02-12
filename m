From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yed: use archive.org link to reproduce even when pruned
Date: Wed, 12 Feb 2025 16:19:08 +0000
Message-ID: <381446.rc1952994868@nixpkgs.nixlore.dev>
In-Reply-To: <381446.patch.96df4116de67@nixpkgs.nixlore.dev>
References: <381446@nixpkgs.nixlore.dev> <381446.patch.96df4116de67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381446#discussion_r1952994868
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ye/yed/package.nix b/pkgs/by-name/ye/yed/package.nix
> @@ -13,7 +13,8 @@ stdenv.mkDerivation rec {
>    version = "3.25";
>  
>    src = fetchzip {
> -    url = "https://www.yworks.com/resources/yed/demo/${pname}-${version}.zip";
> +    # to update: archive https://www.yworks.com/resources/yed/demo/${pname}-${version}.zip
> +    url = "https://web.archive.org/web/20250212125159/https://www.yworks.com/resources/yed/demo/${pname}-${version}.zip";

```suggestion
    # to update: archive https://www.yworks.com/resources/yed/demo/yEd-${version}.zip
    url = "https://web.archive.org/web/20250212125159/https://www.yworks.com/resources/yed/demo/yEd-${version}.zip";
```
