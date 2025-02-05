From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.openwisp-controller: init at 1.1.0
Date: Wed, 05 Feb 2025 20:17:16 +0000
Message-ID: <369437.rc1943609908@nixpkgs.nixlore.dev>
In-Reply-To: <369437.patch.a25b24556d55@nixpkgs.nixlore.dev>
References: <369437@nixpkgs.nixlore.dev> <369437.patch.a25b24556d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369437#discussion_r1943609908
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openwisp-controller/default.nix b/pkgs/development/python-modules/openwisp-controller/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-5KJR2b+AxonytE22c7AOC6/CnaPDyT5hhrcIHnpxh8o=";
> +  };
> +
> +  propagatedBuildInputs = [ django ];
> +
> +  nativeBuildInputs = [

And change that to build-system
