From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] styluslabs-write: init at 2024-10-12
Date: Tue, 08 Oct 2024 04:57:20 +0000
Message-ID: <346463.rc1791189878@nixpkgs.nixlore.dev>
In-Reply-To: <346463.r2353384650@nixpkgs.nixlore.dev>
References: <346463@nixpkgs.nixlore.dev> <346463.r2353384650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346463#discussion_r1791189878
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/styluslabs-write3/package.nix b/pkgs/by-name/st/styluslabs-write3/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +        --replace-fail 'LIBS += -pthread -ldl -lX11 -lXi' "LIBS += \$(SDL_LIBS)"
> +    # cat syncscribble/Makefile
> +  '';
> +
> +  preBuild = ''
> +    # vendored statically linked SDL 2.24.1 as git submodule is not used
> +    # https://github.com/pbsurf/SDL/commits/write-linux
> +    # make -f ../scribbleres/SDL-Makefile.unix DEBUG=0 BUILDDIR=LinuxRel

This comment is not comprehensible, please make it clearer.
