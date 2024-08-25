From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.python-{watcherclient,zaqarclient,zunclient}: init
Date: Sun, 25 Aug 2024 12:41:45 +0000
Message-ID: <331610.rc1730328819@nixpkgs.nixlore.dev>
In-Reply-To: <331610.patch.c4ff89b0002b@nixpkgs.nixlore.dev>
References: <331610@nixpkgs.nixlore.dev> <331610.patch.c4ff89b0002b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331610#discussion_r1730328819
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-zaqarclient/default.nix b/pkgs/development/python-modules/python-zaqarclient/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  env.PBR_VERSION = version;
> +
> +  build-system = [
> +    openstackdocstheme
> +    pbr
> +    setuptools
> +    sphinxHook
> +  ];

```suggestion
  build-system = [
    pbr
    setuptools
  ];
  
  nativeBuildInputs = [
    openstackdocstheme
    sphinxHook
  ];
```
