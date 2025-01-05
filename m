From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.asonic: init at 2.0.0
Date: Sun, 05 Jan 2025 03:29:15 +0000
Message-ID: <357578.rc1903189401@nixpkgs.nixlore.dev>
In-Reply-To: <357578.patch.ac4bda350c45@nixpkgs.nixlore.dev>
References: <357578@nixpkgs.nixlore.dev> <357578.patch.ac4bda350c45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357578#discussion_r1903189401
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asonic/default.nix b/pkgs/development/python-modules/asonic/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "asonic";
> +  version = "2.0.0";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-cw9Pk4DQBH48RA3d0C63k2V2hsiQqNx1bQI3r0nhki8=";

Can you use `hash` instead of `sha256`?
- #325892
