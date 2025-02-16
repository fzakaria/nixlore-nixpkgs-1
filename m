From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pex: drop phaer from maintainers
Date: Sun, 16 Feb 2025 21:12:09 +0000
Message-ID: <382636.rc1957415840@nixpkgs.nixlore.dev>
In-Reply-To: <382636.patch.1f9f11a562e4@nixpkgs.nixlore.dev>
References: <382636@nixpkgs.nixlore.dev> <382636.patch.1f9f11a562e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382636#discussion_r1957415840
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pex/default.nix b/pkgs/development/python-modules/pex/default.nix
> @@ -8,14 +8,14 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    hash = "sha256-2JeQ1zGKZorVqx+2OzjdF7nln00t42yxP2O0e6AVGx4=";
> +    hash = "sha256-kHTvgXe51TencKDkFQAAdyPXuJLBNpJ0NIy1KB8p5JQ=";
>    };
>  
>    build-system = [ hatchling ];

The referenced PR migrated away from hatchling to setuptools, so this should be updated as well
