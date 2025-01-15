From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.{gdsfactory,kfactory,klayout,rectangle-packer,rectpack,ruamel-yaml-string}: init
Date: Wed, 15 Jan 2025 11:57:17 +0000
Message-ID: <355506.rc1916438261@nixpkgs.nixlore.dev>
In-Reply-To: <355506.patch.6f738e08020e@nixpkgs.nixlore.dev>
References: <355506@nixpkgs.nixlore.dev> <355506.patch.6f738e08020e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355506#discussion_r1916438261
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/klayout/default.nix b/pkgs/development/python-modules/klayout/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  buildInputs = [
> +    curl
> +    expat
> +    libpng
> +  ];
> +
> +  pythonImportsCheck = [ "klayout" ];
> +

Why no tests for this package?
