From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-mcp-server: init at 0.5.4
Date: Wed, 18 Jun 2025 04:27:46 +0000
Message-ID: <417101.rc2153609635@nixpkgs.nixlore.dev>
In-Reply-To: <417101.patch.a81ebaf39e1b@nixpkgs.nixlore.dev>
References: <417101@nixpkgs.nixlore.dev> <417101.patch.a81ebaf39e1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417101#discussion_r2153609635
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-mcp-server/default.nix b/pkgs/development/python-modules/django-mcp-server/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    repo = "django-mcp-server";
> +    rev = "6be13da2434ba0e5a414d692b999e88122b37e0d";
> +    hash = "sha256-MaJq+NCfYuNyvDhz5oZ3po5+XkJeE1qSOwcaqJfJl+o=";
> +  };
> +
> +  build-system = [ poetry-core ];
> +
> +  pythonImportsCheckPhase = ''

remove
