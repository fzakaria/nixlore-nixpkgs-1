From: "Amronos" <Amronos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-pkg-config: init at 0.1.0
Date: Tue, 17 Mar 2026 18:34:15 +0000
Message-ID: <411341.rc2948791627@nixpkgs.nixlore.dev>
In-Reply-To: <411341.patch.d3793b46a6e7@nixpkgs.nixlore.dev>
References: <411341@nixpkgs.nixlore.dev> <411341.patch.d3793b46a6e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411341#discussion_r2948791627
X-GitHub-Login: Amronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-pkg-config/default.nix b/pkgs/development/python-modules/colcon-pkg-config/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    "colcon_pkg_config"
> +  ];
> +
> +  disabledTests = [ "test_build_package" ];
> +
> +  disabledTestPaths = [
> +    "test/test_flake8.py"
> +  ];

Could you add an explanation for why they are disabled?
