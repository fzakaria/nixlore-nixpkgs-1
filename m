From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-lasuite: init at 0.0.9
Date: Sat, 26 Apr 2025 04:05:12 +0000
Message-ID: <401770.rc2061149292@nixpkgs.nixlore.dev>
In-Reply-To: <401770.patch.a1b841ad9318@nixpkgs.nixlore.dev>
References: <401770@nixpkgs.nixlore.dev> <401770.patch.a1b841ad9318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401770#discussion_r2061149292
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-lasuite/default.nix b/pkgs/development/python-modules/django-lasuite/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +      ruff
> +    ];
> +  };
> +
> +  pythonImportsCheck = [
> +    "lasuite"
> +  ];
> +

consider adding pytestCheckHook
