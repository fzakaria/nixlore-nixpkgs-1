From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] canaille: init at 0.0.56, add module
Date: Fri, 30 Aug 2024 10:42:41 +0000
Message-ID: <333225.rc1738401947@nixpkgs.nixlore.dev>
In-Reply-To: <333225.rc1736718027@nixpkgs.nixlore.dev>
References: <333225@nixpkgs.nixlore.dev> <333225.rc1736718027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333225#discussion_r1738401947
X-GitHub-Login: erictapen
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

Okay, so `sdist` doesn't check anything useful either? I basically copied stuff from their `tox.ini` there.
