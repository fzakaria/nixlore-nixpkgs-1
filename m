From: "BeaudanBrown" <BeaudanBrown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luna-base: init at 1.0.0
Date: Mon, 02 Dec 2024 22:26:57 +0000
Message-ID: <360984.rc1866713361@nixpkgs.nixlore.dev>
In-Reply-To: <360984.patch.9a4e56a6bd01@nixpkgs.nixlore.dev>
References: <360984@nixpkgs.nixlore.dev> <360984.patch.9a4e56a6bd01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360984#discussion_r1866713361
X-GitHub-Login: BeaudanBrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luna-base/package.nix b/pkgs/by-name/lu/luna-base/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  buildInputs = [
> +    fftw
> +  ];
> +
> +  buildPhase = ''
> +    make -j $NIX_BUILD_CORES
> +  '';

I have accepted this change but this results in a single-threaded build for me, is there a reason why this is desirable?
