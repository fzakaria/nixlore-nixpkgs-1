From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pennylane: init at 0.43.2
Date: Sat, 03 Jan 2026 20:35:27 +0000
Message-ID: <415364.rc2659137173@nixpkgs.nixlore.dev>
In-Reply-To: <415364.rc2654820828@nixpkgs.nixlore.dev>
References: <415364@nixpkgs.nixlore.dev> <415364.rc2654820828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415364#discussion_r2659137173
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy-openblas32/default.nix b/pkgs/development/python-modules/scipy-openblas32/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "scipy-openblas32";
> +  version = "0.3.30.359.2";
> +  format = "wheel";
> +
> +  # Since this is intended to be a binary distribution of openblas for python
> +  # it makes sense to use the prebuilt binaries. Building from source did not work "out-of-the-box".

@Aleksanaa please correct my explanation if I missed something.
