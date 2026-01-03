From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix kmscon module
Date: Sat, 03 Jan 2026 03:22:35 +0000
Message-ID: <391574.rc2658682202@nixpkgs.nixlore.dev>
In-Reply-To: <391574@nixpkgs.nixlore.dev>
References: <391574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391574#discussion_r2658682202
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/km/kmscon/package.nix b/pkgs/by-name/km/kmscon/package.nix
> @@ -43,10 +50,12 @@ stdenv.mkDerivation {
> [...]
>      libxkbcommon
>      pango
> -    pixman
>      systemdLibs
>      libgbm
>      check
> +
> +    # Not sure if autoPatchShebangs is needed, but according to r-vdp bash is required.

It hardcodes the scripts shebangs. Otherwise it leaves them as /usr/bin/env bash.

```suggestion
```
