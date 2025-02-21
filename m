From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] rails-new: init at 0.5.0
Date: Fri, 21 Feb 2025 00:43:42 +0000
Message-ID: <378144.rc1964568589@nixpkgs.nixlore.dev>
In-Reply-To: <378144.r2631536598@nixpkgs.nixlore.dev>
References: <378144@nixpkgs.nixlore.dev> <378144.r2631536598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378144#discussion_r1964568589
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rails-new/package.nix b/pkgs/by-name/ra/rails-new/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "rails-new";
> +  version = "0.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "rails";
> +    repo = "rails-new";
> +    rev = "v${version}";

tag
