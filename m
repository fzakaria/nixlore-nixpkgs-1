From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.setuptools-dso: rename from setuptools_dso
Date: Thu, 21 Mar 2024 10:23:00 +0000
Message-ID: <297047.rc1533599651@nixpkgs.nixlore.dev>
In-Reply-To: <297047.patch.2685c876a71a@nixpkgs.nixlore.dev>
References: <297047@nixpkgs.nixlore.dev> <297047.patch.2685c876a71a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297047#discussion_r1533599651
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools-dso/default.nix b/pkgs/development/python-modules/setuptools-dso/default.nix
> @@ -6,12 +6,13 @@
> [...]
>    format = "pyproject";
>  
>    src = fetchPypi {
> -    inherit pname version;
> +    pname = "setuptools_dso";
> +    inherit version;
>      hash = "sha256-sjAZ9enOw3vF3zqXNbhu45SM5/sv2kIwfKC6SWJdG0Q=";
>    };

```suggestion
  build-system = [
    setuptools
  ];
```
Could you please add `build-system` explicitly?
