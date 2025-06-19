From: "Rixxc" <Rixxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] age-plugin-xwing: init at 0.2.0
Date: Thu, 19 Jun 2025 12:16:40 +0000
Message-ID: <380587.rc2156878179@nixpkgs.nixlore.dev>
In-Reply-To: <380587.rc2138487451@nixpkgs.nixlore.dev>
References: <380587@nixpkgs.nixlore.dev> <380587.rc2138487451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380587#discussion_r2156878179
X-GitHub-Login: Rixxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/age-plugin-xwing/package.nix b/pkgs/by-name/ag/age-plugin-xwing/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "age-plugin-xwing";
> +  version = "0.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Rixxc";
> +    repo = pname;

Hey, I've implemented the suggested change. Is there a reason why this is preferred?
