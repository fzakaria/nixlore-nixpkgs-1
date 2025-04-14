From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wxGTK32, python3Packages.wxpython: update to libsoup_3
Date: Mon, 14 Apr 2025 15:58:53 +0000
Message-ID: <398405.rc2042451808@nixpkgs.nixlore.dev>
In-Reply-To: <398405.patch.17ddcf7c4535@nixpkgs.nixlore.dev>
References: <398405@nixpkgs.nixlore.dev> <398405.patch.17ddcf7c4535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398405#discussion_r2042451808
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
> @@ -188,6 +186,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    cmakeFlags = [
>      "-DSLIC3R_STATIC=0"
> +    "-DDSLIC3R_PCH=0"

```suggestion
    "-DSLIC3R_PCH=0"
```
Though maybe it isn't needed after all, if it builds as is
