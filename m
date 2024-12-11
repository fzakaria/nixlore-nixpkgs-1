From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bloomeetunes: init at 2.10.9
Date: Wed, 11 Dec 2024 17:55:48 +0000
Message-ID: <360306.rc1880659993@nixpkgs.nixlore.dev>
In-Reply-To: <360306.patch.1b376d5f6757@nixpkgs.nixlore.dev>
References: <360306@nixpkgs.nixlore.dev> <360306.patch.1b376d5f6757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360306#discussion_r1880659993
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bloomeetunes/package.nix b/pkgs/by-name/bl/bloomeetunes/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  ];
> +
> +  postInstall = ''
> +    install -Dm644 ./assets/icons/bloomee_new_logo_c.png $out/share/pixmaps/bloomeetunes.png
> +  '';
> +
> +  extraWrapProgramArgs = ''
> +    --prefix LD_LIBRARY_PATH : "$out/app/${pname}/lib:${

pname shouldn't be used here
