From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.beanquery: init at 0.1.0
Date: Thu, 11 Jul 2024 14:11:23 +0000
Message-ID: <325917.rc1674088019@nixpkgs.nixlore.dev>
In-Reply-To: <325917.patch.ea3e2b7b8332@nixpkgs.nixlore.dev>
References: <325917@nixpkgs.nixlore.dev> <325917.patch.ea3e2b7b8332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325917#discussion_r1674088019
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beanquery/default.nix b/pkgs/development/python-modules/beanquery/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    python-dateutil
> +    tatsu
> +  ];
> +
> +  pythonRelaxDeps = [
> +    "tatsu"
> +  ];
> +

Could you add `pythonImportsCheck` for a smoke test?
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck-using-pythonimportscheck
