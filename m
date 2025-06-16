From: "MrMebelMan" <MrMebelMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-mcp-server: init at 0.5.4
Date: Mon, 16 Jun 2025 10:14:07 +0000
Message-ID: <417101.rc2149579732@nixpkgs.nixlore.dev>
In-Reply-To: <417101.rc2148944332@nixpkgs.nixlore.dev>
References: <417101@nixpkgs.nixlore.dev> <417101.rc2148944332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417101#discussion_r2149579732
X-GitHub-Login: MrMebelMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-mcp-server/default.nix b/pkgs/development/python-modules/django-mcp-server/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    django
> +    djangorestframework
> +    inflection
> +    mcp
> +    uritemplate
> +  ];
> +
> +  doCheck = true;

I've been trying to make tests run for 2 hours and gave up
