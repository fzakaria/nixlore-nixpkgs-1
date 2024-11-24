From: "james-atkins" <james-atkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] matlab: init at R2024b
Date: Sun, 24 Nov 2024 05:07:06 +0000
Message-ID: <356831.rc1855363812@nixpkgs.nixlore.dev>
In-Reply-To: <356831.rc1848896450@nixpkgs.nixlore.dev>
References: <356831@nixpkgs.nixlore.dev> <356831.rc1848896450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356831#discussion_r1855363812
X-GitHub-Login: james-atkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/matlab/fetcher.nix b/pkgs/applications/science/math/matlab/fetcher.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +let
> +  version = "${release}U${toString update}";
> +  products = [ "MATLAB" ] ++ extra-products;
> +in
> +stdenvNoCC.mkDerivation {
> +  pname = "matlab-download";
> +  inherit version;

Actually that is not true for the passthrus...
