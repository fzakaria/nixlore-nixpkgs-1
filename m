From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.examples: init at 1.0.2
Date: Sat, 12 Oct 2024 07:34:45 +0000
Message-ID: <299322.rc1797625727@nixpkgs.nixlore.dev>
In-Reply-To: <299322.patch.8e2193c6964a@nixpkgs.nixlore.dev>
References: <299322@nixpkgs.nixlore.dev> <299322.patch.8e2193c6964a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299322#discussion_r1797625727
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/examples/default.nix b/pkgs/development/python-modules/examples/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    repo = "examples";
> +    # no commits for 3 years and I don't know what revision
> +    # uses version on PyPI so I am packaging last commit
> +    rev = "2667ad2793c008d4f4c1c62851c99bf7d0d36290";
> +    hash = "sha256-4u5SiM9QOMLYFG6thX5bu6Hw2n0MFUvJlkaiUw/CyA4=";
> +  };
> +
> +  nativeBuildInputs = [

```suggestion
  build-system = [
```
