From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-zsh: init at 0.5.0
Date: Thu, 29 May 2025 00:34:01 +0000
Message-ID: <411843.rc2112967124@nixpkgs.nixlore.dev>
In-Reply-To: <411843.patch.7f4898f2dc77@nixpkgs.nixlore.dev>
References: <411843@nixpkgs.nixlore.dev> <411843.patch.7f4898f2dc77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411843#discussion_r2112967124
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-zsh/default.nix b/pkgs/development/python-modules/colcon-zsh/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
> +    colcon
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytest-cov

```suggestion
    pytest-cov-stub
```
