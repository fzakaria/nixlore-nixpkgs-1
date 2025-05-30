From: "somasis" <somasis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodiPackages.screensaver-asteroids: init at 20.2.0
Date: Fri, 30 May 2025 20:50:19 +0000
Message-ID: <326043.rc2116619396@nixpkgs.nixlore.dev>
In-Reply-To: <326043.rc1677532564@nixpkgs.nixlore.dev>
References: <326043@nixpkgs.nixlore.dev> <326043.rc1677532564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326043#discussion_r2116619396
X-GitHub-Login: somasis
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

Indeed it is. Sorry for the delay!
