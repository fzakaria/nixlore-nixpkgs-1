From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pywebcopy: init at 7.0.2
Date: Wed, 31 Jul 2024 09:48:56 +0000
Message-ID: <331157.rc1698232556@nixpkgs.nixlore.dev>
In-Reply-To: <331157.rc1698215402@nixpkgs.nixlore.dev>
References: <331157@nixpkgs.nixlore.dev> <331157.rc1698215402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331157#discussion_r1698232556
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywebcopy/default.nix b/pkgs/development/python-modules/pywebcopy/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    hash = "sha256-H10GiPyAvX6UVM5by4TqW+z6tcwPqskMnTML3BWJdVU=";
> +  };
> +
> +  postPatch = ''
> +    touch requirements.txt
> +  '';
> +
> +  build-system = with python3Packages; [ setuptools ];

Fixed
