From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.skops: init at 0.9.0
Date: Thu, 13 Jun 2024 02:32:41 +0000
Message-ID: <317010.rc1637407299@nixpkgs.nixlore.dev>
In-Reply-To: <317010.patch.267de9251634@nixpkgs.nixlore.dev>
References: <317010@nixpkgs.nixlore.dev> <317010.patch.267de9251634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317010#discussion_r1637407299
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skops/default.nix b/pkgs/development/python-modules/skops/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +      --replace-fail "--cov-report=term-missing" ""
> +  '';
> +
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```
It's better to use `dependencies` to conform `pyproject.toml`.
