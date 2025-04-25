From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangohud: fix cross build
Date: Fri, 25 Apr 2025 03:45:48 +0000
Message-ID: <401554.rc2059518687@nixpkgs.nixlore.dev>
In-Reply-To: <401554.patch.a9129be240bc@nixpkgs.nixlore.dev>
References: <401554@nixpkgs.nixlore.dev> <401554.patch.a9129be240bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401554#discussion_r2059518687
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/mangohud/default.nix b/pkgs/tools/graphics/mangohud/default.nix
> @@ -177,7 +177,7 @@ stdenv.mkDerivation (finalAttrs: {
>      [
>        addDriverRunpath
>        glslang
> -      mako
> +      buildPackages.python3Packages.mako

```suggestion
      python3Packages.mako
```
