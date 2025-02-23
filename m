From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espanso: 2.2-unstable-2024-05-14 -> 2.2-unstable-2025-01-24
Date: Sun, 23 Feb 2025 02:53:12 +0000
Message-ID: <383686.rc1966654641@nixpkgs.nixlore.dev>
In-Reply-To: <383686.patch.37f0f5497463@nixpkgs.nixlore.dev>
References: <383686@nixpkgs.nixlore.dev> <383686.patch.37f0f5497463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383686#discussion_r1966654641
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/espanso/package.nix b/pkgs/by-name/es/espanso/package.nix
> @@ -31,28 +32,28 @@ assert stdenv.hostPlatform.isDarwin -> !x11Support;
> [...]
>    };
>  
>    cargoLock = {
>      lockFile = ./Cargo.lock;
> -    outputHashes = {
> -      "yaml-rust-0.4.6" = "sha256-wXFy0/s4y6wB3UO19jsLwBdzMy7CGX4JoUt5V6cU7LU=";
> -    };
> +    outputHashes = { };

Can `outputHashes` just be omitted?
