From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: recommend fetchCargoVendor
Date: Sun, 26 Jan 2025 18:35:17 +0000
Message-ID: <377006.rc1929839903@nixpkgs.nixlore.dev>
In-Reply-To: <377006.patch.165e3d9fb5ee@nixpkgs.nixlore.dev>
References: <377006@nixpkgs.nixlore.dev> <377006.patch.165e3d9fb5ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377006#discussion_r1929839903
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -63,18 +64,7 @@ hash using `nix-hash --to-sri --type sha256 "<original sha256>"`.
> [...]
> -{
> -  useFetchCargoVendor = true;
> -  cargoHash = "sha256-RqPVFovDaD2rW31HyETJfQ0qVwFxoGEvqkIgag3H6KU=";
> -}
> -```
> -
> -If this method still does not work, you can resort to copying the `Cargo.lock` file into nixpkgs
> +If this method does not work, you can resort to copying the `Cargo.lock` file into nixpkgs

How about adding a nuance here, saying that while copying the `Cargo.lock` in `nixpkgs` works, it is not the best solution, and it should be used in last resort. In those case, an issue should be open upstream, asking the package author to include the file in the repo.
