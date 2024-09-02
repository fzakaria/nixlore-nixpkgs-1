From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pbr: 6.0.0 -> 6.1.0
Date: Mon, 02 Sep 2024 11:16:26 +0000
Message-ID: <338653.rc1740743136@nixpkgs.nixlore.dev>
In-Reply-To: <338653.patch.82af94db4c99@nixpkgs.nixlore.dev>
References: <338653@nixpkgs.nixlore.dev> <338653.patch.82af94db4c99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338653#discussion_r1740743136
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pbr/default.nix b/pkgs/development/python-modules/pbr/default.nix
> @@ -8,15 +8,19 @@
> [...]
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
> +    setuptools # for pkg_resources
> +  ];
>  
>    # check in passthru.tests.pytest to escape infinite recursion with fixtures
>    doCheck = false;

I think the passthru tests are failing but the ofborg logs are currently not loading for me.
