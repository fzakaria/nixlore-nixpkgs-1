From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smlfut: init at 1.1.0
Date: Wed, 29 Nov 2023 07:45:13 +0000
Message-ID: <268106.rc1408872588@nixpkgs.nixlore.dev>
In-Reply-To: <268106.rc1408820940@nixpkgs.nixlore.dev>
References: <268106@nixpkgs.nixlore.dev> <268106.rc1408820940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268106#discussion_r1408872588
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smlfut/package.nix b/pkgs/by-name/sm/smlfut/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +
> +  enableParallelBuilding = true;
> +
> +  nativeBuildInputs = [ mlton ];
> +
> +  # Set as an environment variable in all the phase scripts.
> +  MLCOMP = "mlton";

Might have gotten lost in the squash :/
