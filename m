From: "chadac" <chadac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnicli: init at 2025.4.0
Date: Sat, 12 Apr 2025 22:39:42 +0000
Message-ID: <397421.rc2040754642@nixpkgs.nixlore.dev>
In-Reply-To: <397421.rc2035942137@nixpkgs.nixlore.dev>
References: <397421@nixpkgs.nixlore.dev> <397421.rc2035942137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397421#discussion_r2040754642
X-GitHub-Login: chadac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omnicli/package.nix b/pkgs/by-name/om/omnicli/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  fetchFromGitHub,
> +  lib,
> +  openssl,
> +  perl,
> +  pkg-config,
> +  rustPlatform,
> +}:
> +rustPlatform.buildRustPackage rec {

Nice, that's really useful! I've run into that overriding issue with `src` before, glad this makes it cleaner. Made all the fixes.
