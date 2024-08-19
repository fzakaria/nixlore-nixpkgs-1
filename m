From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beanprice: init at 20240619
Date: Mon, 19 Aug 2024 16:14:49 +0000
Message-ID: <325901.rc1722042447@nixpkgs.nixlore.dev>
In-Reply-To: <325901.rc1717568320@nixpkgs.nixlore.dev>
References: <325901@nixpkgs.nixlore.dev> <325901.rc1717568320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325901#discussion_r1722042447
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beanprice/default.nix b/pkgs/development/python-modules/beanprice/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    "beancount"
> +    "beanprice"
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/beancount/beanprice";
> +    description = "Price quotes fetcher for Beancount";
> +    longDescription = ''

Don't think so. Converted to use buildPythonApplication instead of buildPythonPackage
