From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.fireworks-ai: 0.15.13 -> 0.17.16
Date: Mon, 23 Jun 2025 20:09:56 +0000
Message-ID: <416762.rc2162446714@nixpkgs.nixlore.dev>
In-Reply-To: <416762.patch.64deeffc0802@nixpkgs.nixlore.dev>
References: <416762@nixpkgs.nixlore.dev> <416762.patch.64deeffc0802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416762#discussion_r2162446714
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asyncstdlib-fw/default.nix b/pkgs/development/python-modules/asyncstdlib-fw/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "asyncstdlib"
> +  ];
> +
> +  meta = {
> +    description = "Fork of asyncstdlib that work with fireworks-ai";
> +    homepage = "https://pypi.org/project/asyncstdlib-fw/";

Why not use the GH repo as the homepage?
