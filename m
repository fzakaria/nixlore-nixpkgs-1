From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scopehal-apps: init at 0-unstable-2024-08-22
Date: Wed, 28 Aug 2024 16:27:46 +0000
Message-ID: <336646.rc1734979750@nixpkgs.nixlore.dev>
In-Reply-To: <336646.patch.30a4e6db2a30@nixpkgs.nixlore.dev>
References: <336646@nixpkgs.nixlore.dev> <336646.patch.30a4e6db2a30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336646#discussion_r1734979750
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ff/ffts/package.nix b/pkgs/by-name/ff/ffts/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    "-DCURRENT_GIT_VERSION=${lib.substring 0 7 src.rev}"
> +    "-DENABLE_SHARED=ON"
> +    "-Wno-deprecated"
> +  ];
> +
> +  meta = with lib; {
> +    description = "The Fastest Fourier Transform in the South";
> +    homepage = "http://anthonix.com/ffts";

This homepage seems dead. Maybe directly link Valve github fork?
