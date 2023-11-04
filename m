From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] added candy-icons icon package
Date: Sat, 04 Nov 2023 05:45:58 +0000
Message-ID: <264047.rc1382338978@nixpkgs.nixlore.dev>
In-Reply-To: <264047.r1713711260@nixpkgs.nixlore.dev>
References: <264047@nixpkgs.nixlore.dev> <264047.r1713711260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264047#discussion_r1382338978
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/candy-icons/default.nix b/pkgs/data/icons/candy-icons/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +stdenvNoCC.mkDerivation {
> +  pname = "candy-icons";
> +  version = "0.6.8";
> +
> +  nativeBuildInputs = [ gtk3 ];
> +
> +  src = fetchzip {
> +    url = "https://github.com/EliverLara/candy-icons/archive/37b4566b4bfcdad99131a236ef1fc74db89a302e.zip";

Why is this pulling a random commit? Also can we use `fetchFromGitHub` here?
