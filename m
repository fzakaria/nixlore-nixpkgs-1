From: "laggron42" <laggron42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.sphinxcontrib-trio: init at 1.1.2
Date: Wed, 18 Dec 2024 17:14:30 +0000
Message-ID: <296880.rc1890585285@nixpkgs.nixlore.dev>
In-Reply-To: <296880.rc1889818557@nixpkgs.nixlore.dev>
References: <296880@nixpkgs.nixlore.dev> <296880.rc1889818557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296880#discussion_r1890585285
X-GitHub-Login: laggron42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-trio/default.nix b/pkgs/development/python-modules/sphinxcontrib-trio/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  build-system = [
> +    setuptools
> +    wheel
> +  ];
> +
> +  dependencies = [ sphinx ];
> +

It's added now, waiting for the CI to pass
