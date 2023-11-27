From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mtv-dl: init at 0.23.25
Date: Mon, 27 Nov 2023 21:25:11 +0000
Message-ID: <270215.rc1406765332@nixpkgs.nixlore.dev>
In-Reply-To: <270215.rc1406085501@nixpkgs.nixlore.dev>
References: <270215@nixpkgs.nixlore.dev> <270215.rc1406085501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270215#discussion_r1406765332
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/durationpy/default.nix b/pkgs/development/python-modules/durationpy/default.nix
> @@ -0,0 +1,17 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "durationpy";
> +  version = "0.5";
> +
> +  src = fetchPypi {
> +    inherit version pname;
> +    sha256 = "sha256-XvlBa1J7UNci80ZVvs+3Xkkijrgvh7hV7RkRszFLVAg=";

Updated
