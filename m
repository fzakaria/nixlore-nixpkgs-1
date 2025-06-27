From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] py-wacz: init at 0.5.0
Date: Fri, 27 Jun 2025 08:22:41 +0000
Message-ID: <420437.rc2171188813@nixpkgs.nixlore.dev>
In-Reply-To: <420437.patch.116c9317c0fa@nixpkgs.nixlore.dev>
References: <420437@nixpkgs.nixlore.dev> <420437.patch.116c9317c0fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420437#discussion_r2171188813
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wacz/default.nix b/pkgs/development/python-modules/wacz/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    "test_verify_signed"
> +  ];
> +
> +  pythonImportsCheck = [
> +    "wacz"
> +  ];
> +
> +  dontCheckRuntimeDeps = true;

I guess here is similar to cdxj-indexer only reason avoid check dependencies are typer requirements are too strict. Use `pythonRelaxDeps` instead.
