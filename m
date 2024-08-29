From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] canaille: init at 0.0.56, add module
Date: Thu, 29 Aug 2024 16:55:02 +0000
Message-ID: <333225.rc1736718027@nixpkgs.nixlore.dev>
In-Reply-To: <333225.patch.4cba155cc2bf@nixpkgs.nixlore.dev>
References: <333225@nixpkgs.nixlore.dev> <333225.patch.4cba155cc2bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333225#discussion_r1736718027
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-webtest/default.nix b/pkgs/development/python-modules/flask-webtest/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    twine
> +    flask-sqlalchemy
> +    greenlet
> +  ];
> +
> +  checkPhase = ''
> +    python3 setup.py sdist
> +    twine check dist/*

That's pretty useless: https://twine.readthedocs.io/en/stable/index.html#twine-check
```suggestion
```
