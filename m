From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rcon: init at 2.4.9
Date: Tue, 08 Jul 2025 04:39:10 +0000
Message-ID: <423385.rc2191458004@nixpkgs.nixlore.dev>
In-Reply-To: <423385.rc2191448013@nixpkgs.nixlore.dev>
References: <423385@nixpkgs.nixlore.dev> <423385.rc2191448013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423385#discussion_r2191458004
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rcon/default.nix b/pkgs/development/python-modules/rcon/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    extension = "tar.gz";
> +    hash = "sha256-1BqDEdwTNS2jUWP0ajzBPrIPXN4Sl7dbVudkXvdtCkg=";
> +  };
> +
> +  build-system = [ setuptools ];
> +  nativeBuildInputs = [ setuptools-scm ];

It does, it can contain multiple programs. The distinction between `build-system` and `nativeBuildInputs` is that the first is for Python tools and the latter is for non-Python ones
