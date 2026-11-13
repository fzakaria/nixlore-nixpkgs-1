From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lazylibrarian: init at 0-unstable-2025-07-08
Date: Fri, 13 Nov 2026 16:25:25 +0000
Message-ID: <423722.rc4565864864@nixpkgs.nixlore.dev>
In-Reply-To: <423722.patch.f9e2b48f8f2d@nixpkgs.nixlore.dev>
References: <423722@nixpkgs.nixlore.dev> <423722.patch.f9e2b48f8f2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423722#discussion_r4565864864
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slskd-api/default.nix b/pkgs/development/python-modules/slskd-api/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  build-system = [
> +    setuptools
> +    setuptools-git-versioning
> +  ];
> +
> +  dependencies = [ requests ];
> +
> +  # No tests in the sdist.

We want to fetch from the primary source, not the sdist https://github.com/bigoulours/slskd-python-api/tree/main/test
