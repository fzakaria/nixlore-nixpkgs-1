From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-poppler: init at 0.4.1
Date: Tue, 29 Oct 2024 08:59:45 +0000
Message-ID: <351620.rc1820381798@nixpkgs.nixlore.dev>
In-Reply-To: <351620.rc1819207203@nixpkgs.nixlore.dev>
References: <351620@nixpkgs.nixlore.dev> <351620.rc1819207203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351620#discussion_r1820381798
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-poppler/default.nix b/pkgs/development/python-modules/python-poppler/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  patches = [
> +    # Prevent Meson from downloading pybind11, use system version instead
> +    ./use_system_pybind11.patch
> +  ];
> +
> +  build-system = [ setuptools ];
> +
> +  build-inputs = [ pybind11 ];

Ups, my fault, fixed it!
