From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] skim: 0.16.1 -> 0.16.2
Date: Sun, 27 Apr 2025 19:23:51 +0000
Message-ID: <402339.rc2062703773@nixpkgs.nixlore.dev>
In-Reply-To: <402339.patch.c5100f58fbd2@nixpkgs.nixlore.dev>
References: <402339@nixpkgs.nixlore.dev> <402339.patch.c5100f58fbd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402339#discussion_r2062703773
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skim/package.nix b/pkgs/by-name/sk/skim/package.nix
> @@ -71,6 +71,7 @@ rustPlatform.buildRustPackage rec {
>      maintainers = with lib.maintainers; [
>        dywedir
>        getchoo
> +      krovuxdev

Doesn't exist on release-24.11
