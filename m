From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add newdawn pkgs
Date: Sat, 14 Dec 2024 13:44:14 +0000
Message-ID: <364975.rc1885068611@nixpkgs.nixlore.dev>
In-Reply-To: <364975.patch.5dab7571fa4d@nixpkgs.nixlore.dev>
References: <364975@nixpkgs.nixlore.dev> <364975.patch.5dab7571fa4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364975#discussion_r1885068611
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ansi-cheatsheet/package.nix b/pkgs/by-name/an/ansi-cheatsheet/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    zig build --global-cache-dir $cacheDir
> +  '';
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp zig-out/bin/ansi $out/bin
> +  '';
> +  meta = with lib; {
> +    description = "A cheatsheet for ansi escape codes";

Use proper capitalization and avoid leading articles (see pkgs/README.md)

```suggestion
    description = "Cheatsheet for ANSI escape codes";
```
