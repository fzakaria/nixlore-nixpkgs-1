From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Wed, 28 Aug 2024 09:56:16 +0000
Message-ID: <331011.rc1734367327@nixpkgs.nixlore.dev>
In-Reply-To: <331011.patch.3fc45e16ab9b@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev> <331011.patch.3fc45e16ab9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#discussion_r1734367327
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/default.nix b/pkgs/development/compilers/zig/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +}:
> +let
> +  versions = {
> +    "0.9.0" = {
> +      llvmPackages = llvmPackages_13;
> +      hash = "sha256-x2c4c9RSrNWGqEngio4ArW7dJjW0gg+8nqBwPcR721k=";
> +      bootstrapHashes = {
> +        "linux-aarch64" = "sha256:00m6nxp64nf6pwq407by52l8i0f2m4mw6hj17jbjdjd267b6sgri";

Can we use sri hashes here?
