From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jpeg2png: init at 1.02
Date: Thu, 29 May 2025 14:21:49 +0000
Message-ID: <411817.rc2114082727@nixpkgs.nixlore.dev>
In-Reply-To: <411817.rc2112967988@nixpkgs.nixlore.dev>
References: <411817@nixpkgs.nixlore.dev> <411817.rc2112967988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411817#discussion_r2114082727
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jp/jpeg2png/package.nix b/pkgs/by-name/jp/jpeg2png/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "jpeg2png";
> +  version = "1.02";
> +
> +  src = fetchFromGitHub {
> +    owner = "ThioJoe";
> +    repo = "jpeg2png";
> +    rev = "v${version}";

Done.
