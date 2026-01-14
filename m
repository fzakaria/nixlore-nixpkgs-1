From: "jokatzke" <jokatzke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.datasketch: init at 1.9.0
Date: Wed, 14 Jan 2026 08:37:25 +0000
Message-ID: <424318.rc2689484126@nixpkgs.nixlore.dev>
In-Reply-To: <424318.rc2687119553@nixpkgs.nixlore.dev>
References: <424318@nixpkgs.nixlore.dev> <424318.rc2687119553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424318#discussion_r2689484126
X-GitHub-Login: jokatzke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybloomfiltermap3/default.nix b/pkgs/development/python-modules/pybloomfiltermap3/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  # build
> +  setuptools,
> +  cython,
> +  # check
> +  pytest,
> +}:
> +
> +buildPythonPackage rec {

 Ah, good to know, thanks! :)
