From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] napari: 0.4.18 -> 0.4.19
Date: Mon, 19 Feb 2024 09:26:57 +0000
Message-ID: <289733.rc1494246089@nixpkgs.nixlore.dev>
In-Reply-To: <289733.patch.50f78df6941d@nixpkgs.nixlore.dev>
References: <289733@nixpkgs.nixlore.dev> <289733.patch.50f78df6941d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289733#discussion_r1494246089
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/superqt/default.nix b/pkgs/development/python-modules/superqt/default.nix
> @@ -1,44 +1,44 @@
> [...]
> -  nativeBuildInputs = [ setuptools-scm ];
> +  nativeBuildInputs = [
> +    hatch-vcs
> +    hatchling
> +  ];
>  
>    propagatedBuildInputs = [
>      pyqt5

`pyqt5` should go to `passthru.optional-dependencies.pyqt5`.
https://github.com/pyapp-kit/superqt/blob/0fd25aa66540335c949efd5873bc8f665ba7e4b6/pyproject.toml#L71
