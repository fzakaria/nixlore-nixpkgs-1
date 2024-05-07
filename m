From: "Rconybea" <Rconybea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.sphinxcontrib-ditaa: init at 1.0.2
Date: Tue, 07 May 2024 04:38:39 +0000
Message-ID: <309426.rc1591801472@nixpkgs.nixlore.dev>
In-Reply-To: <309426.rc1590572903@nixpkgs.nixlore.dev>
References: <309426@nixpkgs.nixlore.dev> <309426.rc1590572903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309426#discussion_r1591801472
X-GitHub-Login: Rconybea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-ditaa/default.nix b/pkgs/development/python-modules/sphinxcontrib-ditaa/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  format = "setuptools";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "57f2e13b059b38fde89580beca916ac6ca7456b2d706c3ddea9dd4890e5f5bd3";
> +  };
> +
> +  buildInputs = [ mock sphinx-testing ];

copypasta from sphinxcontrib-blockdiag,   my bad.
