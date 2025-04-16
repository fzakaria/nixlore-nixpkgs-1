From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] weblate: 5.10.4 -> 5.11
Date: Wed, 16 Apr 2025 13:13:30 +0000
Message-ID: <398994.rc2046908158@nixpkgs.nixlore.dev>
In-Reply-To: <398994.patch.30e34896e2ca@nixpkgs.nixlore.dev>
References: <398994@nixpkgs.nixlore.dev> <398994.patch.30e34896e2ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398994#discussion_r2046908158
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/disposable-email-domains/default.nix b/pkgs/development/python-modules/disposable-email-domains/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  optional-dependencies = {
> +    dev = [
> +      check-manifest

What would a Nixpkgs user use this for? Usually optional-dependencies like `dev` or `lint` is not included in pythonPackages.
