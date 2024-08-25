From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.python-{watcherclient,zaqarclient,zunclient}: init
Date: Sun, 25 Aug 2024 12:42:45 +0000
Message-ID: <331610.rc1730328961@nixpkgs.nixlore.dev>
In-Reply-To: <331610.patch.3ac0b617b418@nixpkgs.nixlore.dev>
References: <331610@nixpkgs.nixlore.dev> <331610.patch.3ac0b617b418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331610#discussion_r1730328961
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-zunclient/default.nix b/pkgs/development/python-modules/python-zunclient/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +  env.PBR_VERSION = version;
> +
> +  build-system = [
> +    openstackdocstheme
> +    pbr
> +    setuptools
> +    sphinxHook
> +  ];

same here
