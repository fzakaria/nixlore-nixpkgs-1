From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flamelens: init at 0.3.1
Date: Tue, 18 Feb 2025 02:29:51 +0000
Message-ID: <382873.rc1958977001@nixpkgs.nixlore.dev>
In-Reply-To: <382873.patch.306f4436bcac@nixpkgs.nixlore.dev>
References: <382873@nixpkgs.nixlore.dev> <382873.patch.306f4436bcac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382873#discussion_r1958977001
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flamelens/package.nix b/pkgs/by-name/fl/flamelens/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "flamelens";
> +  version = "0.3.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "YS-L";
> +    repo = pname;
> +    rev = "v${version}";

use tag here instead please
