From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mackup: init at 0.8.40
Date: Sun, 02 Jun 2024 17:14:02 +0000
Message-ID: <311340.rc1623574352@nixpkgs.nixlore.dev>
In-Reply-To: <311340.patch.61d1d59c32e6@nixpkgs.nixlore.dev>
References: <311340@nixpkgs.nixlore.dev> <311340.patch.61d1d59c32e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311340#discussion_r1623574352
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mackup/package.nix b/pkgs/by-name/ma/mackup/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-hAIl9nGFRaROlt764IZg4ejw+b1dpnYpiYq4CB9dJqQ=";
> +  };
> +
> +  nativeBuildInputs = with python3Packages; [
> +    poetry-core
> +    pythonRelaxDepsHook
> +    setuptools

```suggestion
```
the package uses poetry-core as its build system
