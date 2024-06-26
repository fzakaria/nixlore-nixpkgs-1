From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.ffcv: fix tests
Date: Wed, 26 Jun 2024 03:43:19 +0000
Message-ID: <322042.rc1653884360@nixpkgs.nixlore.dev>
In-Reply-To: <322042.rc1652676149@nixpkgs.nixlore.dev>
References: <322042@nixpkgs.nixlore.dev> <322042.rc1652676149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322042#discussion_r1653884360
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffcv/default.nix b/pkgs/development/python-modules/ffcv/default.nix
> @@ -24,16 +34,15 @@ buildPythonPackage rec {
>      hash = "sha256-L2mwGFivq/gtAw+1D6U2jbW6VxYgetHX7OUrjwyybqE=";
>    };
>  
> +  build-system = [ setuptools ];

Done! Thanks for the feedback.
