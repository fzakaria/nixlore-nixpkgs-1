From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.sphinxcontrib-ditaa: init at 1.0.2
Date: Mon, 06 May 2024 06:06:38 +0000
Message-ID: <309426.rc1590573537@nixpkgs.nixlore.dev>
In-Reply-To: <309426.patch.197d6261ebf8@nixpkgs.nixlore.dev>
References: <309426@nixpkgs.nixlore.dev> <309426.patch.197d6261ebf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309426#discussion_r1590573537
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-ditaa/default.nix b/pkgs/development/python-modules/sphinxcontrib-ditaa/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "57f2e13b059b38fde89580beca916ac6ca7456b2d706c3ddea9dd4890e5f5bd3";
> +  };
> +
> +  buildInputs = [ mock sphinx-testing ];
> +  propagatedBuildInputs = [ sphinx ditaa ];

```suggestion
  dependencies = [ sphinx ditaa ];
```
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
