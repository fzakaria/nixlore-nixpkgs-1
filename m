From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openomf: init at 0.8.1
Date: Sat, 15 Feb 2025 23:26:57 +0000
Message-ID: <382398.rc1957208549@nixpkgs.nixlore.dev>
In-Reply-To: <382398.patch.fafba57b31e9@nixpkgs.nixlore.dev>
References: <382398@nixpkgs.nixlore.dev> <382398.patch.fafba57b31e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382398#discussion_r1957208549
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openomf/package.nix b/pkgs/by-name/op/openomf/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "openomf";
> +  version = "0.7.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "omf2097";
> +    repo = "openomf";
> +    rev = finalAttrs.version;

use tag here instead
