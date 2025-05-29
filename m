From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-package-information: init at 0.4.0
Date: Thu, 29 May 2025 00:33:09 +0000
Message-ID: <411851.rc2112966561@nixpkgs.nixlore.dev>
In-Reply-To: <411851.patch.f35e564ec5dd@nixpkgs.nixlore.dev>
References: <411851@nixpkgs.nixlore.dev> <411851.patch.f35e564ec5dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411851#discussion_r2112966561
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-package-information/default.nix b/pkgs/development/python-modules/colcon-package-information/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  dependencies = [
> +    colcon
> +    packaging
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytest-cov

```suggestion
    pytest-cov-stub
```
