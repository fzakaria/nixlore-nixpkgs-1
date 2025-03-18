From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kind-lang: init at 0.1.0.0-unstable-2024-12-09
Date: Tue, 18 Mar 2025 07:31:51 +0000
Message-ID: <371934.rc2000376944@nixpkgs.nixlore.dev>
In-Reply-To: <371934.rc1990210833@nixpkgs.nixlore.dev>
References: <371934@nixpkgs.nixlore.dev> <371934.rc1990210833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371934#discussion_r2000376944
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kind-lang/derivation.nix b/pkgs/by-name/ki/kind-lang/derivation.nix
> @@ -0,0 +1,45 @@
> [...]
> +  lib,
> +  mtl,
> +  parsec,
> +}:
> +mkDerivation {
> +  pname = "kind-lang";
> +  version = "0.1.0.0";
> +  src = fetchgit {

Oh, in that case it is okay. Does cabal2nix have an option to put a comment at the top, stating that the file was generated?
