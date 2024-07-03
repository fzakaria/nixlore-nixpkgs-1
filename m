From: "laalsaas" <laalsaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Sublime syntax converter
Date: Wed, 03 Jul 2024 07:28:11 +0000
Message-ID: <286401.rc1663666602@nixpkgs.nixlore.dev>
In-Reply-To: <286401.rc1558149083@nixpkgs.nixlore.dev>
References: <286401@nixpkgs.nixlore.dev> <286401.rc1558149083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286401#discussion_r1663666602
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libetebase/package.nix b/pkgs/by-name/li/libetebase/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    ln -s $out/lib/libetebase.so $out/lib/libetebase.so.0
> +  '';
> +
> +  meta = with lib; {
> +    description = "A C library for Etebase";
> +    homepage = "https://www.etebase.com/";
> +    license = licenses.bsd3;
> +    broken = stdenv.isDarwin;

I have no way of testing if it's broken on other platforms, since I have only access to x86_64-linux machines. However, since this is a very basic ruby packages, it _should_ work on all platforms supported by ruby, right?
