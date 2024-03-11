From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lastversion, python3Packages.lastversion: init at 3.5.0
Date: Mon, 11 Mar 2024 01:46:13 +0000
Message-ID: <291176.rc1519055221@nixpkgs.nixlore.dev>
In-Reply-To: <291176.patch.a457d05aaa87@nixpkgs.nixlore.dev>
References: <291176@nixpkgs.nixlore.dev> <291176.patch.a457d05aaa87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291176#discussion_r1519055221
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lastversion/default.nix b/pkgs/development/python-modules/lastversion/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +    # install_requires
> +    "cachecontrol" # Use newer cachecontrol that uses filelock instead of lockfile
> +    "urllib3" # The cachecontrol and requests incompatibility issue is closed
> +    # tests_requires
> +    "pytest-xdist" # The upstream issue is closed
> +    # docs_requires
> +    "mkdocs"
> +    "mkdors-material"

```suggestion
    "mkdocs-material"
```

, I suppose.
