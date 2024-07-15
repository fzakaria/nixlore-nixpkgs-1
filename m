From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodiPackages.screensaver-asteroids: init at 20.2.0
Date: Mon, 15 Jul 2024 09:16:58 +0000
Message-ID: <326043.rc1677532564@nixpkgs.nixlore.dev>
In-Reply-To: <326043.patch.449fb183592b@nixpkgs.nixlore.dev>
References: <326043@nixpkgs.nixlore.dev> <326043.patch.449fb183592b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326043#discussion_r1677532564
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/screensaver-asteroids/default.nix b/pkgs/applications/video/kodi/addons/screensaver-asteroids/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  extraBuildInputs = [ pkg-config glm libGL ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/xbmc/screensaver.asteroids";
> +    description = "A screensaver that plays Asteroids";
> +    platforms = platforms.all;
> +    license = licenses.gpl2Only;

are you sure? i think it might be `licenses.gpl2Plus` for this project
