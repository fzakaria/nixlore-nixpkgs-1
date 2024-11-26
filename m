From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nagstamon: 3.14.0 -> 3.16.2
Date: Tue, 26 Nov 2024 23:13:39 +0000
Message-ID: <349714.rc1859385199@nixpkgs.nixlore.dev>
In-Reply-To: <349714.rc1859177268@nixpkgs.nixlore.dev>
References: <349714@nixpkgs.nixlore.dev> <349714.rc1859177268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349714#discussion_r1859385199
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nagstamon/package.nix b/pkgs/by-name/na/nagstamon/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  build-system = with python3Packages; [ setuptools ];
> +
> +  buildInputs = [
> +    qt6Packages.qtmultimedia
> +    qt6Packages.qtbase
> +    qt6Packages.qtsvg
> +    qt6Packages.qtwayland
> +  ];

Thanks for the tip. Fixed.
