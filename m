From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZLUDA: init at 3
Date: Wed, 06 Mar 2024 14:43:41 +0000
Message-ID: <288644.rc1514604944@nixpkgs.nixlore.dev>
In-Reply-To: <288644.rc1513843780@nixpkgs.nixlore.dev>
References: <288644@nixpkgs.nixlore.dev> <288644.rc1513843780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288644#discussion_r1514604944
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zl/zluda/package.nix b/pkgs/by-name/zl/zluda/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    ln -s libcusparse.so $out/lib/libcusparse.so.11
> +    ln -s libcufft.so    $out/lib/libcufft.so.10
> +    ln -s libcudnn.so    $out/lib/libcudnn.so.8
> +    ln -s libcudnn.so    $out/lib/libcudnn.so.7
> +    ln -s libnvcuda.so   $out/lib/libcuda.so.1
> +    ln -s libnvcuda.so   $out/lib/libcuda.so
> +    ln -s libcublas.so   $out/lib/libcublas.so.11
> +    ln -s libcublas.so   $out/lib/libcublas.so.10

Makes sense :) fixed
