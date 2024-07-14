From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.shiny: init at 0.10.2
Date: Sun, 14 Jul 2024 09:27:53 +0000
Message-ID: <326910.rc1677093256@nixpkgs.nixlore.dev>
In-Reply-To: <326910.r2176613794@nixpkgs.nixlore.dev>
References: <326910@nixpkgs.nixlore.dev> <326910.r2176613794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326910#discussion_r1677093256
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/htmltools/default.nix b/pkgs/development/python-modules/htmltools/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    owner = "posit-dev";
> +    repo = "py-htmltools";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-H0M9dY8CNQAMEGEGHhPIWEYRmk4omCuVFgJUg8ef8Zw=";
> +  };
> +
> +  build-system = [ setuptools ];
> +  dependencies = [ typing-extensions ];

`packaging` is missing from dependencies.
