From: "m04f" <m04f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.djoser: init at 2.3.1
Date: Sat, 21 Jun 2025 08:40:30 +0000
Message-ID: <418489.rc2159979676@nixpkgs.nixlore.dev>
In-Reply-To: <418489.rc2159862452@nixpkgs.nixlore.dev>
References: <418489@nixpkgs.nixlore.dev> <418489.rc2159862452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418489#discussion_r2159979676
X-GitHub-Login: m04f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/djoser/default.nix b/pkgs/development/python-modules/djoser/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ];
> +
> +  pyproject = true;
> +
> +  build-system = [
> +    poetry-core
> +  ];
> +

The tests rely on another Python module that isn't currently packaged with Nix. Should I create a separate pull request to add the new package, or include it in this one?
