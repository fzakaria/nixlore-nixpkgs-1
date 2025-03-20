From: "dandedotdev" <dandedotdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yew-fmt: 0.5.5 -> 0.6
Date: Thu, 20 Mar 2025 02:55:25 +0000
Message-ID: <390947.rc2004733420@nixpkgs.nixlore.dev>
In-Reply-To: <390947.rc2001535013@nixpkgs.nixlore.dev>
References: <390947@nixpkgs.nixlore.dev> <390947.rc2001535013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390947#discussion_r2004733420
X-GitHub-Login: dandedotdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ye/yew-fmt/package.nix b/pkgs/by-name/ye/yew-fmt/package.nix
> @@ -2,22 +2,26 @@
>    lib,
>    rustfmt,
>    rustPlatform,
> +  rust-bin,

Sorry for my carelessness, I think I am using `24.11` locally:

```rust
pkgs = import
    (fetchTarball
      "https://github.com/nixos/nixpkgs/tarball/nixos-24.11"
    )
    { overlays = [ rust_overlay ]; };
```
