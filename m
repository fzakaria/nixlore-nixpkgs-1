From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multiqc: init at 1.25.1
Date: Mon, 06 Jan 2025 19:19:15 +0000
Message-ID: <364029.rc1904543098@nixpkgs.nixlore.dev>
In-Reply-To: <364029.rc1903164411@nixpkgs.nixlore.dev>
References: <364029@nixpkgs.nixlore.dev> <364029.rc1903164411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364029#discussion_r1904543098
X-GitHub-Login: pluiedev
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

PyPI source releases often have tests stripped, which isn't ideal. I personally would recommend using source repos if possible
