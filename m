From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.autopep8: add support for python 3.12
Date: Fri, 01 Mar 2024 14:03:48 +0000
Message-ID: <292563.rc1509056640@nixpkgs.nixlore.dev>
In-Reply-To: <292563.patch.43724ca07635@nixpkgs.nixlore.dev>
References: <292563@nixpkgs.nixlore.dev> <292563.patch.43724ca07635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292563#discussion_r1509056640
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/autopep8/default.nix b/pkgs/development/python-modules/autopep8/default.nix
> @@ -1,20 +1,26 @@
> [...]
> +  pyproject = true;
>  
>    disabled = pythonOlder "3.7";
>  
> +  build-system = [
> +    setuptools
> +  ];
> +

Please move this below patches.
