From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-findutils: init at 0.7.0
Date: Wed, 12 Mar 2025 22:45:06 +0000
Message-ID: <389352.rc1992394657@nixpkgs.nixlore.dev>
In-Reply-To: <389352.patch.999050ec3c26@nixpkgs.nixlore.dev>
References: <389352@nixpkgs.nixlore.dev> <389352.patch.999050ec3c26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389352#discussion_r1992394657
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uu/uutils-findutils/package.nix b/pkgs/by-name/uu/uutils-findutils/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    name = "uutils-findutils-${finalAttrs.version}";
> +    hash = "sha256-nZOa7O0S9ykFM9sH6aqlAPtv3hWKF/vAXZYNRnjcOj4=";
> +  };
> +
> +  nativeBuildInputs = [
> +    rustPlatform.cargoSetupHook
> +  ];
> +

```suggestion
```

`buildRustPackage` already adds this hook
