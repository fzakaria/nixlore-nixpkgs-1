From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-ttf: init at 3.2.0, maintainers: add charain
Date: Tue, 18 Mar 2025 07:35:24 +0000
Message-ID: <390310.rc2000381182@nixpkgs.nixlore.dev>
In-Reply-To: <390310.rc2000370404@nixpkgs.nixlore.dev>
References: <390310@nixpkgs.nixlore.dev> <390310.rc2000370404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390310#discussion_r2000381182
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3-ttf/package.nix b/pkgs/by-name/sd/sdl3-ttf/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    repo = "SDL_ttf";
> +    tag = "release-${finalAttrs.version}";
> +    hash = "sha256-eq7yWw7PWIeXWjuNHaQUiV+x0qng4FJNscsYRALK40I=";
> +  };
> +
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/libsdl-org/SDL_ttf/commit/ad2ffa8.patch?full_index=1";

That correction looks wrong, you changed the `.patch`. not the `ad2ffa8`
