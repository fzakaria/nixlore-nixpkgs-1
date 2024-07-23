From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mingtest: init at 0.1.9
Date: Tue, 23 Jul 2024 16:17:27 +0000
Message-ID: <327902.rc1688347685@nixpkgs.nixlore.dev>
In-Reply-To: <327902.rc1682964845@nixpkgs.nixlore.dev>
References: <327902@nixpkgs.nixlore.dev> <327902.rc1682964845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327902#discussion_r1688347685
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mingtest/package.nix b/pkgs/by-name/mi/mingtest/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +stdenv.mkDerivation {
> +  name = "mingtest";
> +  version = "0.1.9-4";
> +  src = fetchFromGitHub {
> +    owner = "craflin";
> +    repo = "mingtest";
> +    rev = "b6af8ada0908ea855a563ef43d5543bab8512d7d";

@jackyliu16 never use `finalAttrs.pname` in a url, see #326683
