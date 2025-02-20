From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.coiled: init at 1.79.2
Date: Thu, 20 Feb 2025 16:44:08 +0000
Message-ID: <383626.rc1963975544@nixpkgs.nixlore.dev>
In-Reply-To: <383626.patch.213b94958dc1@nixpkgs.nixlore.dev>
References: <383626@nixpkgs.nixlore.dev> <383626.patch.213b94958dc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383626#discussion_r1963975544
X-GitHub-Login: GaetanLepage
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

```suggestion
    hatchling
    hatch-vcs
```
Those are the only two listed in the `pyproject.toml`.
