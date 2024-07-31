From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pgsrip: init at 0.1.11
Date: Wed, 31 Jul 2024 11:55:00 +0000
Message-ID: <316209.rc1698383253@nixpkgs.nixlore.dev>
In-Reply-To: <316209@nixpkgs.nixlore.dev>
References: <316209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316209#discussion_r1698383253
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pgsrip/default.nix b/pkgs/development/python-modules/pgsrip/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    flake8
> +    mypy
> +  ];
> +
> +  checkPhase = ''
> +    flake8
> +    mypy --check-untyped-defs pgsrip
> +  '';

```suggestion
```
we don't care about lints
