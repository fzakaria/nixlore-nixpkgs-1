From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinxext-rediraffe: init at 0.2.7
Date: Tue, 11 Mar 2025 02:06:08 +0000
Message-ID: <371065.rc1988251437@nixpkgs.nixlore.dev>
In-Reply-To: <371065.rc1987179752@nixpkgs.nixlore.dev>
References: <371065@nixpkgs.nixlore.dev> <371065.rc1987179752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371065#discussion_r1988251437
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxext-rediraffe/default.nix b/pkgs/development/python-modules/sphinxext-rediraffe/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  fetchFromGitHub,
> +  sphinx,
> +  setuptools,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "sphinxext-rediraffe";
> +  version = "0.2.7";

Done, thanks for the review!
