From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] deepin desktop environment: update
Date: Sat, 15 Jun 2024 22:00:09 +0000
Message-ID: <310778.rc1641568246@nixpkgs.nixlore.dev>
In-Reply-To: <310778.patch.f670b4741560@nixpkgs.nixlore.dev>
References: <310778@nixpkgs.nixlore.dev> <310778.patch.f670b4741560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310778#discussion_r1641568246
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/deepin-anything-module/default.nix b/pkgs/os-specific/linux/deepin-anything-module/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +, deepin
> +, kernel
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "deepin-anything-module";
> +  version = deepin.deepin-anything.version;
> +  src = deepin.deepin-anything.src;

```suggestion
  inherit (deepin.deepin-anything) version src;
```
