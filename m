From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] carburetor: init at 5.0.0
Date: Sun, 22 Dec 2024 11:36:58 +0000
Message-ID: <309642.rc1894898184@nixpkgs.nixlore.dev>
In-Reply-To: <309642.patch.d5af8a049f00@nixpkgs.nixlore.dev>
References: <309642@nixpkgs.nixlore.dev> <309642.patch.d5af8a049f00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309642#discussion_r1894898184
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/carburetor/package.nix b/pkgs/by-name/ca/carburetor/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  dependencies = [
> +    python3Packages.setuptools
> +    python3Packages.pygobject3
> +    tractor
> +  ];
> +
> +  meta = with lib; {

Please avoid `with lib`
