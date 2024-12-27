From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pgpy: fix build
Date: Fri, 27 Dec 2024 09:09:29 +0000
Message-ID: <368110.rc1898379930@nixpkgs.nixlore.dev>
In-Reply-To: <368110@nixpkgs.nixlore.dev>
References: <368110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368110#discussion_r1898379930
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/standard-imghdr/default.nix b/pkgs/development/python-modules/standard-imghdr/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    repo = "python-deadlib";
> +    tag = "v${version}";
> +    hash = "sha256-vhGFTd1yXL4Frqli5D1GwOatwByDjvcP8sxgkdu6Jqg=";
> +  };
> +
> +  sourceRoot = "${src.name}/imghdr";
> +
> +  pyproject = true;

This goes further up.
