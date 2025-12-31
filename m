From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pennylane: init at 0.43.2
Date: Wed, 31 Dec 2025 05:18:28 +0000
Message-ID: <415364.rc2654820828@nixpkgs.nixlore.dev>
In-Reply-To: <415364.patch.7e76c59860c4@nixpkgs.nixlore.dev>
References: <415364@nixpkgs.nixlore.dev> <415364.patch.7e76c59860c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415364#discussion_r2654820828
X-GitHub-Login: Aleksanaa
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

This isn't a good excuse, what it basically says is "The upstream gave it to the binary. I tried the simplest way but it didn't work, so I gave up."
