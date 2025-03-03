From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-image: init at 3.2.4
Date: Mon, 03 Mar 2025 22:25:58 +0000
Message-ID: <384531.rc1978329947@nixpkgs.nixlore.dev>
In-Reply-To: <384531.patch.0773546b4603@nixpkgs.nixlore.dev>
References: <384531@nixpkgs.nixlore.dev> <384531.patch.0773546b4603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384531#discussion_r1978329947
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3-image/package.nix b/pkgs/by-name/sd/sdl3-image/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +  enableParallelBuilding = true;
> +
> +  meta = {
> +    description = "SDL image library";
> +    homepage = "https://github.com/libsdl-org/SDL_image";
> +    license = lib.licenses.zlib;
> +    maintainers = lib.teams.sdl.members;

`lib.teams.sdl.members` is sadly empty, you'll have to add someone as maintainer, e.g., yourself
