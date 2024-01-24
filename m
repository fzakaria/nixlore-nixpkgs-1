From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] {mpich,openmpi}: optionally link against slurm's libpmi2
Date: Wed, 24 Jan 2024 17:32:47 +0000
Message-ID: <283071.rc1465312511@nixpkgs.nixlore.dev>
In-Reply-To: <283071.rc1463489431@nixpkgs.nixlore.dev>
References: <283071@nixpkgs.nixlore.dev> <283071.rc1463489431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283071#discussion_r1465312511
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mpich/tests/default.nix b/pkgs/development/libraries/mpich/tests/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ mpi ];
> +
> +  passthru = {
> +    inherit mpi;
> +  };
> +
> +  meta.mainProgram = "cpi";

Done
