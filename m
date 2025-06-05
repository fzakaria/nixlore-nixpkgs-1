From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.spherogram: init at 2.2.1
Date: Thu, 05 Jun 2025 16:54:55 +0000
Message-ID: <414273.rc2129326398@nixpkgs.nixlore.dev>
In-Reply-To: <414273.patch.5d647bfcce74@nixpkgs.nixlore.dev>
References: <414273@nixpkgs.nixlore.dev> <414273.patch.5d647bfcce74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414273#discussion_r2129326398
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/knot-floer-homology/default.nix b/pkgs/development/python-modules/knot-floer-homology/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "3-manifolds";
> +    repo = "knot_floer_homology";
> +    tag = "${version}_as_released";
> +    hash = "sha256:1np0qq9g6jrsld53gp7lailzybw12mzm04g12drk0mcl0vs683qv";

Use an SRI hash.
