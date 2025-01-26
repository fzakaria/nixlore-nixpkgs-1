From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: recommend fetchCargoVendor
Date: Sun, 26 Jan 2025 18:41:32 +0000
Message-ID: <377006.rc1929840925@nixpkgs.nixlore.dev>
In-Reply-To: <377006.rc1929839903@nixpkgs.nixlore.dev>
References: <377006@nixpkgs.nixlore.dev> <377006.rc1929839903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377006#discussion_r1929840925
X-GitHub-Login: alyssais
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

That sounds like a good change but not in scope of changing fetchCargoTarball to fetchCargoVendor.
