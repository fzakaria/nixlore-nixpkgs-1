From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake-lint: init at 1.4.3
Date: Fri, 07 Jun 2024 20:58:20 +0000
Message-ID: <317455.rc1631680249@nixpkgs.nixlore.dev>
In-Reply-To: <317455.patch.d13628ee2bde@nixpkgs.nixlore.dev>
References: <317455@nixpkgs.nixlore.dev> <317455.patch.d13628ee2bde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317455#discussion_r1631680249
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake-lint/package.nix b/pkgs/by-name/cm/cmake-lint/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ python3Packages.setuptools ];
> +
> +  pythonImportsCheck = [ "cmakelint" ];
> +
> +  nativeCheckInputs = with python3Packages; [
> +    pytest-cov

```suggestion
```
we don't care about cov at all. Please patch out the requirement
