From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bevy_cli: init at v0.1.0
Date: Sun, 09 Feb 2025 03:10:52 +0000
Message-ID: <380472.rc1947996374@nixpkgs.nixlore.dev>
In-Reply-To: <380472.patch.a992e88d2880@nixpkgs.nixlore.dev>
References: <380472@nixpkgs.nixlore.dev> <380472.patch.a992e88d2880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380472#discussion_r1947996374
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bevy_cli/package.nix b/pkgs/by-name/be/bevy_cli/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "bevy_cli";
> +  version = "v0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "TheBevyFlock";
> +    repo = "bevy_cli";
> +    rev = "lint-${version}";

use tag
