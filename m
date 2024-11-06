From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.facedancer: 2019.3.2 -> 3.0.4
Date: Wed, 06 Nov 2024 21:01:12 +0000
Message-ID: <353404.rc1831702959@nixpkgs.nixlore.dev>
In-Reply-To: <353404.patch.d4e3e1a37829@nixpkgs.nixlore.dev>
References: <353404@nixpkgs.nixlore.dev> <353404.patch.d4e3e1a37829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353404#discussion_r1831702959
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/facedancer/default.nix b/pkgs/development/python-modules/facedancer/default.nix
> @@ -2,36 +2,53 @@
> [...]
>    pname = "facedancer";
> -  version = "2019.3.2";
> -  format = "setuptools";
> +  version = "3.0.4";
> +  pyproject = true;
> +  disabled = pythonOlder "3.8";
>  
>    src = fetchPypi {

It's better to build this from source, see https://github.com/greatscottgadgets/facedancer
