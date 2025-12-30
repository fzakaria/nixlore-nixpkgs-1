From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pennylane: init at 0.43.2
Date: Tue, 30 Dec 2025 14:07:18 +0000
Message-ID: <415364.rc2653084579@nixpkgs.nixlore.dev>
In-Reply-To: <415364.patch.7e76c59860c4@nixpkgs.nixlore.dev>
References: <415364@nixpkgs.nixlore.dev> <415364.patch.7e76c59860c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415364#discussion_r2653084579
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy-openblas32/default.nix b/pkgs/development/python-modules/scipy-openblas32/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "scipy-openblas32";
> +  version = "0.3.30.359.2";
> +  format = "wheel";
> +
> +  src =
> +    fetchurl
> +      {

Please document the difficulty in building them from source
