From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.fireworks-ai: 0.15.13 -> 0.17.16
Date: Mon, 23 Jun 2025 21:24:54 +0000
Message-ID: <416762.rc2162558794@nixpkgs.nixlore.dev>
In-Reply-To: <416762.rc2162446714@nixpkgs.nixlore.dev>
References: <416762@nixpkgs.nixlore.dev> <416762.rc2162446714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416762#discussion_r2162558794
X-GitHub-Login: sarahec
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

There is no GH repo for this (yet). The developers aren't opening up the repo until this is stable and changing more slowly.
