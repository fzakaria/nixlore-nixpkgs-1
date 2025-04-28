From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-lasuite: init at 0.0.9
Date: Mon, 28 Apr 2025 13:42:48 +0000
Message-ID: <401770.rc2063689191@nixpkgs.nixlore.dev>
In-Reply-To: <401770.rc2061149292@nixpkgs.nixlore.dev>
References: <401770@nixpkgs.nixlore.dev> <401770.rc2061149292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401770#discussion_r2063689191
X-GitHub-Login: soyouzpanda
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

Added.
