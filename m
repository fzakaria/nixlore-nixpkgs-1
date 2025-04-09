From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bezier: init at 2024.6.20
Date: Wed, 09 Apr 2025 20:32:48 +0000
Message-ID: <396039.rc2036102549@nixpkgs.nixlore.dev>
In-Reply-To: <396039.patch.6dd4a9ff9eff@nixpkgs.nixlore.dev>
References: <396039@nixpkgs.nixlore.dev> <396039.patch.6dd4a9ff9eff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396039#discussion_r2036102549
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bezier/default.nix b/pkgs/development/python-modules/bezier/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +      gfortran
> +    ];
> +  };
> +
> +  passthru.updateScript = gitUpdater { };
> +
> +  meta = {
> +    description = "Helper for Bézier Curves, Triangles, and Higher Order Objects";

changelog url would be nice, they do have release messages that describe packaging things too. Seems kinda useful to have.
