From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] marytts: init at 5.2.1-unstable-2024-10-09, nixos/marytts: init
Date: Tue, 12 Nov 2024 17:44:33 +0000
Message-ID: <351933.rc1838528467@nixpkgs.nixlore.dev>
In-Reply-To: <351933.patch.b1b06dcf1492@nixpkgs.nixlore.dev>
References: <351933@nixpkgs.nixlore.dev> <351933.patch.b1b06dcf1492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351933#discussion_r1838528467
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marytts/package.nix b/pkgs/by-name/ma/marytts/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "marytts";
> +  version = "5.2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "marytts";
> +    repo = "marytts";
> +    rev = "1c2aaa0751b7cef8ae83216dd78b4c61232b3840";

Please fetch the tag

https://github.com/marytts/marytts/tree/v5.2.1
