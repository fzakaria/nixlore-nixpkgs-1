From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python311Packages.keras: 3.2.1 -> 3.3.3
Date: Mon, 20 May 2024 08:44:07 +0000
Message-ID: <312985.rc1606454448@nixpkgs.nixlore.dev>
In-Reply-To: <312985.rc1606107155@nixpkgs.nixlore.dev>
References: <312985@nixpkgs.nixlore.dev> <312985.rc1606107155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312985#discussion_r1606454448
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keras/default.nix b/pkgs/development/python-modules/keras/default.nix
> @@ -1,39 +1,73 @@
> [...]
> +, pytest-cov
> +, pytest-xdist
> +, six
> +, scipy
> +, pyyaml
> +, h5py
> +, keras-applications
> +, keras-preprocessing

Indeed, I removed them.
