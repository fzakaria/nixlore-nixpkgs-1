From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pystac-client: init at 0.8.3
Date: Wed, 28 Aug 2024 08:56:37 +0000
Message-ID: <337434.rc1734280429@nixpkgs.nixlore.dev>
In-Reply-To: <337434.rc1731354304@nixpkgs.nixlore.dev>
References: <337434@nixpkgs.nixlore.dev> <337434.rc1731354304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337434#discussion_r1734280429
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pystac-client/default.nix b/pkgs/development/python-modules/pystac-client/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +  build-system = [ setuptools ];
> +
> +  propagatedBuildInputs = [
> +    pystac
> +    python-dateutil
> +    requests
> +  ];

This doesn't work. 

```
       error: attribute 'optional-dependencies' missing

       at /home/imincik/Projects/nix/nixpkgs/code/pkgs/development/python-modules/pystac-client/default.nix:38:8:

           37|     requests
           38|   ] ++ pystac.optional-dependencies.validation;
             |        ^
           39|
```
