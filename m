From: "Anderssorby" <Anderssorby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pennylane: init at 0.43.2
Date: Wed, 31 Dec 2025 09:36:13 +0000
Message-ID: <415364.rc2655093292@nixpkgs.nixlore.dev>
In-Reply-To: <415364.rc2654820828@nixpkgs.nixlore.dev>
References: <415364@nixpkgs.nixlore.dev> <415364.rc2654820828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415364#discussion_r2655093292
X-GitHub-Login: Anderssorby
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

Yes, but I did spend time trying to fix it. If anyone can make it work that is nice, but for now I did not want to spend more time on it. I can share what I have so far if you want.
