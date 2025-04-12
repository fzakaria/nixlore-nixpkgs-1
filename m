From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys: mark as broken on darwin
Date: Sat, 12 Apr 2025 11:27:41 +0000
Message-ID: <398107.rc2040637199@nixpkgs.nixlore.dev>
In-Reply-To: <398107.patch.ad60ae83a2f2@nixpkgs.nixlore.dev>
References: <398107@nixpkgs.nixlore.dev> <398107.patch.ad60ae83a2f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398107#discussion_r2040637199
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/yosys/default.nix b/pkgs/development/compilers/yosys/default.nix
> @@ -177,6 +177,23 @@ stdenv.mkDerivation (finalAttrs: {
>      homepage = "https://yosyshq.net/yosys/";
>      license = licenses.isc;
>      platforms = platforms.all;
> +    badPlatgorms = [

Try again.

```suggestion
    badPlatforms = [
```
