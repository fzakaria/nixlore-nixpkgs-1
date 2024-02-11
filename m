From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xrootd: 5.5.5 -> 5.6.6, python311Packages.xrootd: init at 5.6.6
Date: Sun, 11 Feb 2024 10:43:01 +0000
Message-ID: <285505.rc1485568714@nixpkgs.nixlore.dev>
In-Reply-To: <285505.rc1485450404@nixpkgs.nixlore.dev>
References: <285505@nixpkgs.nixlore.dev> <285505.rc1485450404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285505#discussion_r1485568714
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xrootd/default.nix b/pkgs/development/python-modules/xrootd/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "xrootd";
> +    repo = "xrootd";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-Su3h1/HLj5bAAnKNKz43C2+DbBUhPWKnqpu80FN6YoA=";
> +  };

Of course, thanks !
Done.
