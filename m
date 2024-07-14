From: "loco-choco" <loco-choco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basalt-monado: init at 0-unstable-2024-06-21
Date: Sun, 14 Jul 2024 19:47:36 +0000
Message-ID: <295107.rc1677194822@nixpkgs.nixlore.dev>
In-Reply-To: <295107.rc1676834205@nixpkgs.nixlore.dev>
References: <295107@nixpkgs.nixlore.dev> <295107.rc1676834205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295107#discussion_r1677194822
X-GitHub-Login: loco-choco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/basalt-monado/package.nix b/pkgs/by-name/ba/basalt-monado/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +  meta = with lib; {
> +    description = "A fork of Basalt improved for tracking XR devices with Monado";
> +    homepage = "https://gitlab.freedesktop.org/mateosss/basalt";
> +    license = licenses.bsd3;
> +    mainProgram = "basalt_vio";
> +    maintainers = [ maintainers.locochoco ];
> +    platforms = platforms.all;
> +  };

The patches weren't submitted as MR's, maybe in the future they can be reworked to work as such.
