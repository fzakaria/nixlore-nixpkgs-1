From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] satochip-utils: init at 0.4.0-beta
Date: Wed, 01 Jul 2026 04:52:46 +0000
Message-ID: <402608.rc3503361051@nixpkgs.nixlore.dev>
In-Reply-To: <402608.rc2372165459@nixpkgs.nixlore.dev>
References: <402608@nixpkgs.nixlore.dev> <402608.rc2372165459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402608#discussion_r3503361051
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/satochip-utils/package.nix b/pkgs/by-name/sa/satochip-utils/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  ];
> +
> +  build-system = [ python3Packages.setuptools ];
> +
> +  postInstall = ''
> +    # Install all source files to $out/lib/satochip-utils so that imports work
> +    mkdir -p $out/lib/satochip-utils
> +    cp -r * $out/lib/satochip-utils/

Hi, kind ping @dotlambda do you have any idea on other methods I could use in this case ?
