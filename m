From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-player: init at unstable-2024-03-13
Date: Wed, 23 Oct 2024 16:10:16 +0000
Message-ID: <350710.rc1813114770@nixpkgs.nixlore.dev>
In-Reply-To: <350710.patch.0f1f39a0d691@nixpkgs.nixlore.dev>
References: <350710@nixpkgs.nixlore.dev> <350710.patch.0f1f39a0d691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350710#discussion_r1813114770
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-player/package.nix b/pkgs/by-name/co/cosmic-player/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +  justFlags = [
> +    "--set prefix ${placeholder "out"}"
> +    "--set"
> +    "bin-src"
> +    "target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/cosmic-player"
> +  ];
> +
> +  # LD_LIBRARY_PATH can be removed once tiny-xlib is bumped above 0.2.2

```suggestion
```
