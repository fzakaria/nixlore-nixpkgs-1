From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_crosswords:_0.3.12_=E2=86=92_0.3.15?=
Date: Wed, 02 Jul 2025 08:41:20 +0000
Message-ID: <415376.rc2179477075@nixpkgs.nixlore.dev>
In-Reply-To: <415376.rc2179330085@nixpkgs.nixlore.dev>
References: <415376@nixpkgs.nixlore.dev> <415376.rc2179330085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415376#discussion_r2179477075
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libipuz/package.nix b/pkgs/by-name/li/libipuz/package.nix
> @@ -1,44 +1,60 @@
> [...]
>      ninja
>      pkg-config
> -    glib
> +    rustPlatform.cargoSetupHook
>    ];
>  
>    buildInputs = [
> +    gi-docgen

It builds in either case, but the hash is different, so :shrug:, I've moved it.
