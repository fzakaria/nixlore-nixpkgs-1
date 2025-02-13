From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] refactorex: init at 0.1.43
Date: Thu, 13 Feb 2025 22:40:42 +0000
Message-ID: <381210.rc1955311193@nixpkgs.nixlore.dev>
In-Reply-To: <381210.r2616377328@nixpkgs.nixlore.dev>
References: <381210@nixpkgs.nixlore.dev> <381210.r2616377328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381210#discussion_r1955311193
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/refactorex/default.nix b/pkgs/development/beam-modules/refactorex/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +beamPackages.mixRelease rec {
> +  pname = "refactorex";
> +  version = "0.1.43";
> +
> +  src = fetchFromGitHub {
> +    owner = "gp-pereira";
> +    repo = "refactorex";
> +    rev = version;

use tag
