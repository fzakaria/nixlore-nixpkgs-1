From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.combinadics: init at 0.0.3
Date: Sun, 17 Dec 2023 20:45:10 +0000
Message-ID: <263140.rc1429269371@nixpkgs.nixlore.dev>
In-Reply-To: <263140.patch.fb1ed1bcb3bc@nixpkgs.nixlore.dev>
References: <263140@nixpkgs.nixlore.dev> <263140.patch.fb1ed1bcb3bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263140#discussion_r1429269371
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/combinadics/default.nix b/pkgs/development/python-modules/combinadics/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "combinadics";
> +  version = "0.0.3";
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-CFbtDgcbrFKEYknegVRSUZbc+jS0OCGN53ZYBAUAFD4=";
> +  };
> +  doCheck = false;

Any chance to run the tests (at least partially), or to find out why it won't work?
