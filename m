From: "RobbieBuxton" <RobbieBuxton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.kalshi-python: init at 2.0.0
Date: Tue, 29 Oct 2024 09:54:51 +0000
Message-ID: <352048.rc1820469770@nixpkgs.nixlore.dev>
In-Reply-To: <352048.rc1820462249@nixpkgs.nixlore.dev>
References: <352048@nixpkgs.nixlore.dev> <352048.rc1820462249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352048#discussion_r1820469770
X-GitHub-Login: RobbieBuxton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kalshi-python/default.nix b/pkgs/development/python-modules/kalshi-python/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    urllib3
> +    certifi
> +    python-dateutil
> +    six
> +  ];
> +
> +  build-system = [ setuptools ];
> +

I'll look into it, I suspect they will fail in the sandbox as they are testing against the API tho

EDIT: Nevermind it's fine!
