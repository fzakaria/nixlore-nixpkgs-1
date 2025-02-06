From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gpt4all: 3.4.2 -> 3.9.0
Date: Thu, 06 Feb 2025 14:37:37 +0000
Message-ID: <372723.rc1944841374@nixpkgs.nixlore.dev>
In-Reply-To: <372723.rc1944283826@nixpkgs.nixlore.dev>
References: <372723@nixpkgs.nixlore.dev> <372723.rc1944283826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372723#discussion_r1944841374
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ji/jinja2cpp/package.nix b/pkgs/by-name/ji/jinja2cpp/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  cmakeFlags = [
> +    "-DJINJA2CPP_DEPS_MODE=external"
> +    "-DBoost_INCLUDE_DIR=${lib.getDev boost}/include"
> +    "-DJINJA2CPP_BUILD_TESTS=OFF"
> +    "-DBoost_numeric_conversion_RELEASE=${lib.getDev boost}/include/boost/convert"
> +  ];
> +
> +  meta = with lib; {

See: https://github.com/NixOS/nixpkgs/pull/372723/files#r1944832284
