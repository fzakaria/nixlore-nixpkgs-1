From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tokenizers: 0.21.1 -> 0.21.2
Date: Thu, 26 Jun 2025 06:49:13 +0000
Message-ID: <419584.rc2168297143@nixpkgs.nixlore.dev>
In-Reply-To: <419584.rc2167770130@nixpkgs.nixlore.dev>
References: <419584@nixpkgs.nixlore.dev> <419584.rc2167770130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419584#discussion_r2168297143
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tokenizers/default.nix b/pkgs/development/python-modules/tokenizers/default.nix
> @@ -71,32 +75,22 @@ let
> [...]
> -    inherit
> -      pname
> -      version
> -      src
> -      sourceRoot
> -      ;
> -    hash = "sha256-I7LlBmeVY2rWI0ta6x311iAurQKuutsClrbUgkt9xWk=";
> +  cargoDeps = rustPlatform.importCargoLock {

The included `Cargo.lock` file was giving an error.

I added a comment to clarify the situation.
