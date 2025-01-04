From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multiqc: init at 1.25.1
Date: Sat, 04 Jan 2025 22:56:37 +0000
Message-ID: <364029.rc1903164411@nixpkgs.nixlore.dev>
In-Reply-To: <364029.patch.5e93e48168aa@nixpkgs.nixlore.dev>
References: <364029@nixpkgs.nixlore.dev> <364029.patch.5e93e48168aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364029#discussion_r1903164411
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spectra/default.nix b/pkgs/development/python-modules/spectra/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    sha256 = "sha256-4A2TWTxYqckJ3DX5cd2KN3KXcmO/lQdXmOEnGi76RsA=";
> +  };
> +
> +  dependencies = [ colormath ];
> +
> +  build-system = [ setuptools ];
> +
> +  postInstall = "install -Dm755 $src/spectra/grapefruit.py $out/bin/grapefruit.py";

Maybe `fetchPypi` would be better ? See my PR for inspiration.
