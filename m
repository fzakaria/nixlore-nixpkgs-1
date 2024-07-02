From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam-play-none: init at 0-unstable-2022-12-15
Date: Tue, 02 Jul 2024 14:35:40 +0000
Message-ID: <314116.rc1662656931@nixpkgs.nixlore.dev>
In-Reply-To: <314116.rc1612830093@nixpkgs.nixlore.dev>
References: <314116@nixpkgs.nixlore.dev> <314116.rc1612830093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314116#discussion_r1662656931
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steam-play-none/package.nix b/pkgs/by-name/st/steam-play-none/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +      Steam Play Compatibility Tool to run games as-is
> +
> +      (This is intended for use in the `programs.steam.extraCompatPackages` option only.)
> +    '';
> +    homepage = "https://github.com/Scrumplex/Steam-Play-None";
> +    license = lib.licenses.cc0;
> +    maintainers = with lib.maintainers; [ matthewcroughan scrumplex ];
> +    platforms = [ "x86_64-linux" ];

Not sure, should I set it to `platforms.all` then?
