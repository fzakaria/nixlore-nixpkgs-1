From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.parselmouth: init at 0.4.4
Date: Wed, 14 Aug 2024 15:03:33 +0000
Message-ID: <334636.rc1717106391@nixpkgs.nixlore.dev>
In-Reply-To: <334636.rc1717043133@nixpkgs.nixlore.dev>
References: <334636@nixpkgs.nixlore.dev> <334636.rc1717043133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334636#discussion_r1717106391
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parselmouth/default.nix b/pkgs/development/python-modules/parselmouth/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  postPatch = ''
> +    cp -r --no-preserve=all ${fmt.outPath}/* ./extern/fmt
> +  '';
> +
> +  configurePhase = ''
> +    export MAKEFLAGS=-j$NIX_BUILD_CORES
> +  '';

sorry but this is not working, that's why I added it.
