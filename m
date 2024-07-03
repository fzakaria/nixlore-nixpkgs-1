From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.dmt-core: init at 2.1.0
Date: Wed, 03 Jul 2024 04:34:54 +0000
Message-ID: <320189.rc1663469227@nixpkgs.nixlore.dev>
In-Reply-To: <320189.patch.0c9bad7f0971@nixpkgs.nixlore.dev>
References: <320189@nixpkgs.nixlore.dev> <320189.patch.0c9bad7f0971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320189#discussion_r1663469227
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dmt-core/default.nix b/pkgs/development/python-modules/dmt-core/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    python3Packages.pyarrow
> +    python3Packages.pyqtgraph
> +    python3Packages.pyyaml
> +    python3Packages.requests
> +    python3Packages.scikit-rf
> +    python3Packages.scipy
> +    python3Packages.semver
> +    python3Packages.setuptools

Take them from the argset for easier overrides
