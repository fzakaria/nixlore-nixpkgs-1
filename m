From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.snappy: init at 3.2
Date: Sun, 25 May 2025 19:59:19 +0000
Message-ID: <409968.rc2106293535@nixpkgs.nixlore.dev>
In-Reply-To: <409968.patch.3d1cc9c9f028@nixpkgs.nixlore.dev>
References: <409968@nixpkgs.nixlore.dev> <409968.patch.3d1cc9c9f028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409968#discussion_r2106293535
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cypari/default.nix b/pkgs/development/python-modules/cypari/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    url = "https://ftp.gnu.org/gnu/gmp/${gmpVersion}.tar.bz2";
> +    sha256 = "sha256-rCghGnz7YJuuLiyNYFjWbI/pZDT3QM9v4uR7AA0cIMs=";
> +  };
> +
> +  NIX_LDFLAGS = "-lc";
> +
> +  postPatch = ''
> +    substituteInPlace ./setup.py --replace "/bin/bash" "${bash}/bin/bash"

~There is `patchShebangs` for this~ scratch this, misread.
