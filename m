From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add newdawn pkgs
Date: Mon, 16 Dec 2024 23:57:38 +0000
Message-ID: <364975.rc1887722910@nixpkgs.nixlore.dev>
In-Reply-To: <364975.patch.5dab7571fa4d@nixpkgs.nixlore.dev>
References: <364975@nixpkgs.nixlore.dev> <364975.patch.5dab7571fa4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364975#discussion_r1887722910
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gen/package.nix b/pkgs/by-name/ge/gen/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +rustPlatform.buildRustPackage {
> +  pname = "gen";
> +  version = "1.0.0";
> +  src = fetchFromGitHub {
> +    owner = "NewDawn0";
> +    repo = "gen";
> +    rev = "v1.0.0";
> +    sha256 = lib.fakeHash;

Why is this using fake hashes?
