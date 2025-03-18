From: "joaoymoreira" <joaoymoreira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kind-lang: init at 0.1.0.0-unstable-2024-12-09
Date: Tue, 18 Mar 2025 23:11:28 +0000
Message-ID: <371934.rc2002146409@nixpkgs.nixlore.dev>
In-Reply-To: <371934.rc1961069730@nixpkgs.nixlore.dev>
References: <371934@nixpkgs.nixlore.dev> <371934.rc1961069730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371934#discussion_r2002146409
X-GitHub-Login: joaoymoreira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kind-lang/derivation.nix b/pkgs/by-name/ki/kind-lang/derivation.nix
> @@ -0,0 +1,45 @@
> [...]
> +  hs-highlight,
> +  lib,
> +  mtl,
> +  parsec,
> +}:
> +mkDerivation {
> +  pname = "kind-lang";
> +  version = "0.1.0.0";

why 0.3?
