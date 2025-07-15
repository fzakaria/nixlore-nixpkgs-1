From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-pkg-config: init at 0.1.0
Date: Tue, 15 Jul 2025 11:04:39 +0000
Message-ID: <411341.rc2207165458@nixpkgs.nixlore.dev>
In-Reply-To: <411341.patch.d3793b46a6e7@nixpkgs.nixlore.dev>
References: <411341@nixpkgs.nixlore.dev> <411341.patch.d3793b46a6e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411341#discussion_r2207165458
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-pkg-config/default.nix b/pkgs/development/python-modules/colcon-pkg-config/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  dependencies = [
> +    colcon
> +  ];
> +
> +  nativeCheckInputs = [
> +    pylint
> +    pytest-cov

```suggestion
    pytest-cov-stub
```
