From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sqlpage : 0.20.0 -> 0.22.0
Date: Wed, 05 Jun 2024 11:42:51 +0000
Message-ID: <317280.rc1627593466@nixpkgs.nixlore.dev>
In-Reply-To: <317280.patch.85b88a02f691@nixpkgs.nixlore.dev>
References: <317280@nixpkgs.nixlore.dev> <317280.patch.85b88a02f691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317280#discussion_r1627593466
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sqlpage/default.nix b/pkgs/servers/sqlpage/default.nix
> @@ -11,8 +11,8 @@
>  
>  let
>    apexcharts = fetchurl {
> -    url = "https://cdn.jsdelivr.net/npm/apexcharts@3.47.0/dist/apexcharts.min.js";
> -    sha256 = "sha256-StFDdV+DR9yItbCXAGTK6EUcu613N3vM0i5ngrYZlz4=";
> +    url = "https://cdn.jsdelivr.net/npm/apexcharts@3.49.1/dist/apexcharts.min.js";
> +    sha256 = "sha256-74AuGLJETu9PiPQ69d/gxD3Wy3j10udgC7FQYPQjhyU=";

```suggestion
    hash = "sha256-74AuGLJETu9PiPQ69d/gxD3Wy3j10udgC7FQYPQjhyU=";
```
