From: "kinzokudev" <kinzokudev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tomlq: init at 0.1.6
Date: Fri, 13 Sep 2024 16:35:04 +0000
Message-ID: <340634.rc1759166781@nixpkgs.nixlore.dev>
In-Reply-To: <340634.rc1749933927@nixpkgs.nixlore.dev>
References: <340634@nixpkgs.nixlore.dev> <340634.rc1749933927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340634#discussion_r1759166781
X-GitHub-Login: kinzokudev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tomlq/package.nix b/pkgs/by-name/to/tomlq/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "tomlq";
> +  version = "0.1.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "cryptaliagy";
> +    repo = "tomlq";
> +    rev = version;

is this really needed? it seemed to work completely fine without it
