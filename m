From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.taichi: init at 1.7.3
Date: Sun, 05 Jan 2025 02:24:38 +0000
Message-ID: <370780.rc1903183475@nixpkgs.nixlore.dev>
In-Reply-To: <370780.rc1903116714@nixpkgs.nixlore.dev>
References: <370780@nixpkgs.nixlore.dev> <370780.rc1903116714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370780#discussion_r1903183475
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/taichi/default.nix b/pkgs/development/python-modules/taichi/default.nix
> @@ -0,0 +1,250 @@
> [...]
> +  '';
> +
> +  # dontUseCmakeConfigure = true;
> +  # dontUseNinjaBuild = true;
> +  # dontUseNinjaInstall = true;
> +  dontUseNinjaCheck = true;
> +
> +  doCheck = true;

I was checking something and it said it was off in the repl, but I guess it is on during the build time!
