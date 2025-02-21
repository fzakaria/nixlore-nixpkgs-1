From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.coiled: init at 1.79.2
Date: Fri, 21 Feb 2025 03:06:37 +0000
Message-ID: <383626.rc1964716451@nixpkgs.nixlore.dev>
In-Reply-To: <383626.rc1963975544@nixpkgs.nixlore.dev>
References: <383626@nixpkgs.nixlore.dev> <383626.rc1963975544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383626#discussion_r1964716451
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coiled/default.nix b/pkgs/development/python-modules/coiled/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +    hash = "sha256-PRBmM0YN2MPHRMzDmV9nYhP+Jr0tOxkXgHDnW8pN9ug=";
> +  };
> +
> +  build-system = [
> +    pip
> +    hatchling
> +    hatch-vcs
> +    setuptools

Thanks @GaetanLepage !

I will remove them from the `build-system`. 

I'll move `pip` to dependencies as it seems to be part of dependency [c.f](https://github.com/conda-forge/coiled-feedstock/blob/182c5c967801f56e8c70b63d56706b1df07c9122/recipe/meta.yaml#L45), I think I missed it.
