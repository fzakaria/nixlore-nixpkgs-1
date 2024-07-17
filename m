From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] flaresolverr: init at 3.3.21 + nixos/flaresolverr: initial commit
Date: Wed, 17 Jul 2024 08:41:04 +0000
Message-ID: <324894.rc1680667680@nixpkgs.nixlore.dev>
In-Reply-To: <324894.patch.859f3466f867@nixpkgs.nixlore.dev>
References: <324894@nixpkgs.nixlore.dev> <324894.patch.859f3466f867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324894#discussion_r1680667680
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/undetected-chromedriver/default.nix b/pkgs/development/python-modules/undetected-chromedriver/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  pname = "undetected-chromedriver";
> +  version = "3.5.5";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "ultrafunkamsterdam";
> +    repo = "undetected-chromedriver";
> +    rev = "0aa5fbe252370b4cb2b95526add445392cad27ba";

Maybe add a comment that upstream doesn't actually have tags.
