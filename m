From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.daff: init at 1.3.46
Date: Thu, 29 Feb 2024 11:40:24 +0000
Message-ID: <291597.rc1507440617@nixpkgs.nixlore.dev>
In-Reply-To: <291597.rc1506766483@nixpkgs.nixlore.dev>
References: <291597@nixpkgs.nixlore.dev> <291597.rc1506766483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291597#discussion_r1507440617
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/daff/default.nix b/pkgs/development/python-modules/daff/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-ItDan9ajJ1tUySapyXsYD5JYqtZRE+oY8/7FLLrc2Bg=";
> +  };
> +
> +  propagatedBuildInputs = [
> +  ];
> +

I believe these tests are not related to the python package `daff`. They are for the companion JS package.
