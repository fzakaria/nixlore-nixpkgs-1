From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] SDL1: drop; update SDL_{image,mixer,net,ttf}
Date: Thu, 27 Mar 2025 01:00:58 +0000
Message-ID: <274836.rc2015202102@nixpkgs.nixlore.dev>
In-Reply-To: <274836.rc2009188844@nixpkgs.nixlore.dev>
References: <274836@nixpkgs.nixlore.dev> <274836.rc2009188844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274836#discussion_r2015202102
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/SDL_ttf/package.nix b/pkgs/by-name/sd/SDL_ttf/package.nix
> @@ -1,56 +1,57 @@
> [...]
>      homepage = "https://github.com/libsdl-org/SDL_ttf";
>      description = "SDL TrueType library";
>      license = lib.licenses.zlib;
>      maintainers = lib.teams.sdl.members ++ (with lib.maintainers; [ ]);
>      inherit (SDL.meta) platforms;
>      knownVulnerabilities = [
> -      "CVE-2022-27470"
> +      # CVE applies to SDL2 https://github.com/NixOS/nixpkgs/pull/274836#issuecomment-2708627901

the comment is there to avoid the CVE being added again by some unknowing contributor
