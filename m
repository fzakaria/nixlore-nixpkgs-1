From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klassy: init at 6.4.breeze6.4.0
Date: Mon, 10 Jun 2024 13:46:03 +0000
Message-ID: <318772.rc1633282526@nixpkgs.nixlore.dev>
In-Reply-To: <318772.patch.1162c28d3eef@nixpkgs.nixlore.dev>
References: <318772@nixpkgs.nixlore.dev> <318772.patch.1162c28d3eef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318772#discussion_r1633282526
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kl/klassy/package.nix b/pkgs/by-name/kl/klassy/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  cmakeFlags = [
> +    "-DCMAKE_INSTALL_PREFIX=$out"
> +    "-DBUILD_TESTING=OFF"
> +    "-DKDE_INSTALL_USE_QT_SYS_PATHS=ON"
> +    "-DBUILD_QT5=OFF"
> +    "-DBUILD_QT6=OFF"
> +    "-DBUILD_QT${qtMajorVersion}=ON"
> +  ];

I think you are missing meta and that should be set
