From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dohq-artifactory: init at 0.10.0
Date: Sun, 07 Jul 2024 12:44:48 +0000
Message-ID: <323846.rc1667686553@nixpkgs.nixlore.dev>
In-Reply-To: <323846.patch.fbc274ec8097@nixpkgs.nixlore.dev>
References: <323846@nixpkgs.nixlore.dev> <323846.patch.fbc274ec8097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323846#discussion_r1667686553
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dohq-artifactory/default.nix b/pkgs/development/python-modules/dohq-artifactory/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +, pyjwt
> +, nix-update-script
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "dohq-artifactory";
> +  version = "0.10.0";
> +

Could you add `pyproject = true;` and `build-system = [ setuptools ];` to avoid a legacy build?
