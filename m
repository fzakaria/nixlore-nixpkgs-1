From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.12
Date: Wed, 06 Mar 2024 21:23:59 +0000
Message-ID: <293058.rc1515172359@nixpkgs.nixlore.dev>
In-Reply-To: <293058.patch.2c1ea03a1432@nixpkgs.nixlore.dev>
References: <293058@nixpkgs.nixlore.dev> <293058.patch.2c1ea03a1432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293058#discussion_r1515172359
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +    x264
> +    xorg.libX11
> +    xorg.libXrandr
> +  ];
> +
> +  cmakeFlags = [
> +    "-DWIVRN_BUILD_CLIENT=OFF"
> +    "-DCMAKE_BUILD_TYPE=RelWithDebInfo"

> "-DCMAKE_BUILD_TYPE=RelWithDebInfo"

Set by nixpkgs' (configurable) setup hooks, we shouldn't override them on the per-package basis
