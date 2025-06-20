From: "rskew" <rskew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] logging-tree: Init at 1.10
Date: Fri, 20 Jun 2025 06:10:44 +0000
Message-ID: <408583.rc2158126949@nixpkgs.nixlore.dev>
In-Reply-To: <408583.rc2102741579@nixpkgs.nixlore.dev>
References: <408583@nixpkgs.nixlore.dev> <408583.rc2102741579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408583#discussion_r2158126949
X-GitHub-Login: rskew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/logging-tree/default.nix b/pkgs/development/python-modules/logging-tree/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  # Based on tox.ini
> +  checkPhase = ''
> +    python -m unittest discover logging_tree
> +  '';

It does work, thanks
