From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] universal-android-debloater: unstable-2023-04-10
Date: Wed, 15 Nov 2023 22:57:40 +0000
Message-ID: <267729.rc1394955555@nixpkgs.nixlore.dev>
In-Reply-To: <267729.r1733185995@nixpkgs.nixlore.dev>
References: <267729@nixpkgs.nixlore.dev> <267729.r1733185995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267729#discussion_r1394955555
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/universal-android-debloater/default.nix b/pkgs/misc/universal-android-debloater/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    libglvnd
> +    xorg.libX11
> +    xorg.libXcursor
> +    xorg.libXi
> +    xorg.libXrandr
> +  ];
> +
> +  doCheck = false;

Please specify why the checks are disabled
