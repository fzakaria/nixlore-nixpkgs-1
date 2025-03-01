From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rails-new: init at 0.5.0
Date: Sat, 01 Mar 2025 19:43:45 +0000
Message-ID: <384913.rc1976480625@nixpkgs.nixlore.dev>
In-Reply-To: <384913.patch.50696930b4ba@nixpkgs.nixlore.dev>
References: <384913@nixpkgs.nixlore.dev> <384913.patch.50696930b4ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384913#discussion_r1976480625
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rails-new/package.nix b/pkgs/by-name/ra/rails-new/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    hash = "sha256-7hEdLu9Koi2K2EFIl530yA+BGZmATFCcBMe3htYb0rs=";
> +  };
> +
> +  useFetchCargoVendor = true;
> +
> +  cargoHash = "sha256-FrndtE9hjP1WswfOYJM4LW1UsE8S9QXthYO7P3nzs2I=";
> +
> +  passthru.updateScript = unstableGitUpdater { };

```suggestion
  passthru.updateScript = nix-update-script { };
```
this is not an unstable package. Unstable packages are those who do not have release tags
