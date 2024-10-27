From: "aware70" <aware70@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] supercell-wx: init at 0.4.8
Date: Sun, 27 Oct 2024 21:38:29 +0000
Message-ID: <316266.rc1818187434@nixpkgs.nixlore.dev>
In-Reply-To: <316266.rc1818016225@nixpkgs.nixlore.dev>
References: <316266@nixpkgs.nixlore.dev> <316266.rc1818016225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316266#discussion_r1818187434
X-GitHub-Login: aware70
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/meteorology/supercell-wx/default.nix b/pkgs/applications/science/meteorology/supercell-wx/default.nix
> @@ -0,0 +1,158 @@
> [...]
> +      src = ./patches/skip-git-versioning.patch;
> +      rev = src.rev;
> +    })
> +    # Prevents using some Qt scripts that seemed to break the install step. Fixes missing link to some targets.
> +    ./patches/fix-cmake-install.patch
> +    # }}}
> +
> +    # These may be submitted upstream {{{

Added fetchpatch for the audio codec fix.
