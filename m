From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psychopy: init at 2023.2.4
Date: Wed, 20 Dec 2023 17:30:44 +0000
Message-ID: <274862.rc1432998401@nixpkgs.nixlore.dev>
In-Reply-To: <274862.patch.093b655f4c8a@nixpkgs.nixlore.dev>
References: <274862@nixpkgs.nixlore.dev> <274862.patch.093b655f4c8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274862#discussion_r1432998401
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffpyplayer/default.nix b/pkgs/development/python-modules/ffpyplayer/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +  buildInputs = [
> +    SDL2
> +    ffmpeg-full
> +  ];
> +  propagatedBuildInputs = [

It's unlikely that cython or pytest need to be propagated.
