From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Sat, 12 Jul 2025 10:24:55 +0000
Message-ID: <371092.rc2202495846@nixpkgs.nixlore.dev>
In-Reply-To: <371092.r3012911458@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.r3012911458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r2202495846
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freestnd-c-hdrs/package.nix b/pkgs/by-name/fr/freestnd-c-hdrs/package.nix
> @@ -0,0 +1,31 @@
> +{
> +  lib,
> +  fetchFromGitea,
> +  stdenvNoCC,
> +}:
> +stdenvNoCC.mkDerivation {
> +  pname = "freestnd-c-hdrs";
> +  version = "unstable-2025-04-08";

I think this is supposed to be 0-unstable-2025-04-08. Format is documented in pkgs/README.md.
