From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bezier: init at 2024.6.20
Date: Wed, 09 Apr 2025 20:35:38 +0000
Message-ID: <396039.rc2036106041@nixpkgs.nixlore.dev>
In-Reply-To: <396039.patch.6dd4a9ff9eff@nixpkgs.nixlore.dev>
References: <396039@nixpkgs.nixlore.dev> <396039.patch.6dd4a9ff9eff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396039#discussion_r2036106041
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bezier/default.nix b/pkgs/development/python-modules/bezier/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +    nativeBuildInputs = [
> +      cmake
> +      gfortran
> +    ];
> +  };
> +
> +  passthru.updateScript = gitUpdater { };

Isn't `nix-update-script` preferred here?
