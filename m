From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-sim: init at 0.3.5
Date: Sun, 03 Nov 2024 11:56:19 +0000
Message-ID: <347640.rc1826965391@nixpkgs.nixlore.dev>
In-Reply-To: <347640.patch.226f9c8f73ba@nixpkgs.nixlore.dev>
References: <347640@nixpkgs.nixlore.dev> <347640.patch.226f9c8f73ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347640#discussion_r1826965391
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/git-dummy/default.nix b/pkgs/development/python-modules/git-dummy/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    gitpython
> +    typer
> +    pydantic-settings
> +  ];
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''

Does not work when cross-compiling #308283 (same for other package)
