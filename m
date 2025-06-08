From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/build-support/node: add fetchBunDeps and bun build hooks
Date: Sun, 08 Jun 2025 17:32:51 +0000
Message-ID: <414837.rc2134780874@nixpkgs.nixlore.dev>
In-Reply-To: <414837.patch.a59d2ae679c4@nixpkgs.nixlore.dev>
References: <414837@nixpkgs.nixlore.dev> <414837.patch.a59d2ae679c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414837#discussion_r2134780874
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-bun-deps/default.nix b/pkgs/build-support/node/fetch-bun-deps/default.nix
> @@ -0,0 +1,190 @@
> [...]
> +  fetchBunDeps =
> +    let
> +      f =
> +        {
> +          name ? "offline",
> +          src ? null,
> +          hash ? "",
> +          sha256 ? "",

I think I would remove `sha256`, `hash` is enough.
