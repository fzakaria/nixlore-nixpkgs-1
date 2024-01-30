From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pa-notify: init at 1.5.0
Date: Tue, 30 Jan 2024 04:52:22 +0000
Message-ID: <284867.rc1470588593@nixpkgs.nixlore.dev>
In-Reply-To: <284867.patch.4de6f32046c9@nixpkgs.nixlore.dev>
References: <284867@nixpkgs.nixlore.dev> <284867.patch.4de6f32046c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284867#discussion_r1470588593
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pa-notify/package.nix b/pkgs/by-name/pa/pa-notify/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-356qwSxxxAUNJajsVjH3zqGAZQwMOcoLPSKPZdsCmBM=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    extra-cmake-modules
> +    glib.dev

```suggestion
    glib
```
