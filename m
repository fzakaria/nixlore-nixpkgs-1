From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] localsend: 1.15.4-unstable-2024-10-26 -> 1.16.1
Date: Mon, 11 Nov 2024 03:38:32 +0000
Message-ID: <353481.rc1835915349@nixpkgs.nixlore.dev>
In-Reply-To: <353481.patch.9716e3cd43e2@nixpkgs.nixlore.dev>
References: <353481@nixpkgs.nixlore.dev> <353481.patch.9716e3cd43e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353481#discussion_r1835915349
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/package-source-builders/rhttp/default.nix b/pkgs/development/compilers/dart/package-source-builders/rhttp/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    pname = "rhttp-rs";
> +    inherit version src;
> +
> +    sourceRoot = "${src.name}/rust";
> +
> +    cargoLock =
> +      {
> +        _0_9_1.lockFile = ./Cargo-0.9.1.lock;

Better to use `cargoHash` if there's no git dependencies
