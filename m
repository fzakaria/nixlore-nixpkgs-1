From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprnotify: init at version 0.6.2
Date: Sun, 28 Jul 2024 20:33:53 +0000
Message-ID: <309568.rc1694319915@nixpkgs.nixlore.dev>
In-Reply-To: <309568.patch.f481bb93be2f@nixpkgs.nixlore.dev>
References: <309568@nixpkgs.nixlore.dev> <309568.patch.f481bb93be2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309568#discussion_r1694319915
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprnotify/package.nix b/pkgs/by-name/hy/hyprnotify/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    repo = "hyprnotify";
> +    rev = "v${version}";
> +    hash = "sha256-dAclsaY8gjHFyWe1/df98Tz5a1tJTZz2xvx8CZv1Q6Q=";
> +  };
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +  buildInputs = [

```suggestion
  };

  nativeBuildInputs = [
    pkg-config
  ];

  buildInputs = [
```
