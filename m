From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Thu, 22 Feb 2024 12:37:57 +0000
Message-ID: <278454.rc1499179660@nixpkgs.nixlore.dev>
In-Reply-To: <278454.patch.aeb79caaf67e@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.patch.aeb79caaf67e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1499179660
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +  crfpp = stdenv.mkDerivation {
> +    pname = "mealie-crfpp";
> +    version = "unstable-2024-02-12";
> +    src = fetchFromGitHub {
> +      owner = "mealie-recipes";
> +      repo = "crfpp";
> +      rev = "c56dd9f29469c8a9f34456b8c0d6ae0476110516";
> +      sha256 = "sha256-XNps3ZApU8m07bfPEnvip1w+3hLajdn9+L5+IpEaP0c=";

Generally, prefer hash over sha256, especially with SRI hashes.
