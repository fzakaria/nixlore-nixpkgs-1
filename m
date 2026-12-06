From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: migrate to by-name, update top-level paths to by-name, update OWNERS file
Date: Sun, 06 Dec 2026 22:41:26 +0000
Message-ID: <598375.rc4819244777@nixpkgs.nixlore.dev>
In-Reply-To: <598375.patch.36427361a17d@nixpkgs.nixlore.dev>
References: <598375@nixpkgs.nixlore.dev> <598375.patch.36427361a17d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598375#discussion_r4819244777
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206224126.fpAOE3NZuauMtzQIvT-mOLEWg4KAoSqwUHSB6eEISfo@z>

> diff --git a/ci/OWNERS b/ci/OWNERS
> @@ -371,7 +371,7 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
>  /pkgs/top-level/lua-packages.nix      @NixOS/lua
>  
>  # Neovim
> -/pkgs/applications/editors/neovim           @NixOS/neovim
> +/pkgs/by-name/ne/neovim           @NixOS/neovim

```suggestion
/pkgs/by-name/ne/neovim                     @NixOS/neovim
```
