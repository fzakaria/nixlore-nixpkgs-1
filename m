From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.ale-py: 0.8.1 -> 0.9.0
Date: Tue, 21 May 2024 05:40:13 +0000
Message-ID: <313179.rc1607657258@nixpkgs.nixlore.dev>
In-Reply-To: <313179.patch.ed50bfcf378c@nixpkgs.nixlore.dev>
References: <313179@nixpkgs.nixlore.dev> <313179.patch.ed50bfcf378c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313179#discussion_r1607657258
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ale-py/default.nix b/pkgs/development/python-modules/ale-py/default.nix
> @@ -1,98 +1,92 @@
> [...]
> -      hash = "sha256-NMz0hw8USOj88WryHRkMQNWznnP6+5aWovEYNuocQ2c=";
> -    })
> -    (fetchpatch {
> -      name = "fix-gcc13-compilation-2";
> -      url = "https://github.com/Farama-Foundation/Arcade-Learning-Environment/commit/4c99c7034f17810f3ff6c27436bfc3b40d08da21.patch";
> -      hash = "sha256-66/bDCyMr1RsKk63T9GnFZGloLlkdr/bf5WHtWbX6VY=";
> -    })
> +    # ./patch-sha-check-in-setup.patch

Indeed ! Done
