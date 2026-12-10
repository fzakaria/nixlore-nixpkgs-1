From: "Bailey-Moir" <Bailey-Moir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dedalus: init at 3.0.5
Date: Thu, 10 Dec 2026 21:33:04 +0000
Message-ID: <600199.rc4879560635@nixpkgs.nixlore.dev>
In-Reply-To: <600199.rc4878558223@nixpkgs.nixlore.dev>
References: <600199@nixpkgs.nixlore.dev> <600199.rc4878558223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600199#discussion_r4879560635
X-GitHub-Login: Bailey-Moir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210213304.68ands4taVhaz1kb8qO8e3ee7-ygnjhBBnAuQpQ30rs@z>

> diff --git a/pkgs/development/python-modules/dedalus/default.nix b/pkgs/development/python-modules/dedalus/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +    OMP_NUM_THREADS = 1;
> +    NUMEXPR_MAX_THREADS = 1;
> +  };
> +
> +  buildInputs = [
> +    openmpi
> +    fftw'
> +  ];

I still don't get how `openmpi` and `fftw` should be in `dependencies`, as they are not python dependencies, but I will add it anyway.
