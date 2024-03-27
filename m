From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httpy-cli: init at 1.1.0
Date: Wed, 27 Mar 2024 10:13:17 +0000
Message-ID: <291422.rc1540809562@nixpkgs.nixlore.dev>
In-Reply-To: <291422.rc1540803436@nixpkgs.nixlore.dev>
References: <291422@nixpkgs.nixlore.dev> <291422.rc1540803436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291422#discussion_r1540809562
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/httpy-cli/package.nix b/pkgs/by-name/ht/httpy-cli/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +python3Packages.buildPythonPackage rec {
> +  pname = "httpy-cli";
> +  version = "1.1.0";
> +  format = "setuptools";
> +
> +  src = fetchPypi {
> +    inherit pname version;

Is this what you asked for?
Because I just copied the examples from the documentation here https://nixos.wiki/wiki/Packaging/Python#install_binary_release
