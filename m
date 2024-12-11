From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harmony-music: init at 1.10.31
Date: Wed, 11 Dec 2024 17:54:34 +0000
Message-ID: <360298.rc1880658318@nixpkgs.nixlore.dev>
In-Reply-To: <360298.patch.1da8cde7e757@nixpkgs.nixlore.dev>
References: <360298@nixpkgs.nixlore.dev> <360298.patch.1da8cde7e757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360298#discussion_r1880658318
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/harmony-music/package.nix b/pkgs/by-name/ha/harmony-music/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  };
> +
> +  postInstall = ''
> +    install -Dm644 ./assets/icons/icon.png $out/share/pixmaps/harmony-music.png
> +  '';
> +
> +  extraWrapProgramArgs = ''
> +    --prefix LD_LIBRARY_PATH : "$out/app/${pname}/lib:${

pname shouldn't be used here
