From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] otb: init at 9.0.0
Date: Sun, 17 Nov 2024 05:28:28 +0000
Message-ID: <325630.rc1845294161@nixpkgs.nixlore.dev>
In-Reply-To: <325630.rc1845249444@nixpkgs.nixlore.dev>
References: <325630@nixpkgs.nixlore.dev> <325630.rc1845249444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325630#discussion_r1845294161
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otb/itk_4_13/package.nix b/pkgs/by-name/ot/otb/itk_4_13/package.nix
> @@ -0,0 +1,146 @@
> [...]
> +    hdf5-cpp
> +    libjpeg
> +    libpng
> +    libtiff
> +    zlib
> +  ];
> +
> +  meta = {

Thanks @FliegendeWurst !

I have set the platforms to Linux.
