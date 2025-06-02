From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Mon, 02 Jun 2025 15:45:17 +0000
Message-ID: <413255.rc2121555687@nixpkgs.nixlore.dev>
In-Reply-To: <413255.patch.c81e4553eb28@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev> <413255.patch.c81e4553eb28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#discussion_r2121555687
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -11,19 +11,98 @@
> [...]
> +    set(CMAKE_CXX_FLAGS \"\${CMAKE_CXX_FLAGS} \${CLANG_FLAGS}\")
> +  ";
> +in
>  llvmPackages.stdenv.mkDerivation (finalAttrs: {
>    pname = "fex";
> -  version = "2505";
> +  # version = "2505";
> +  version = "5811914a784cc6fdfdc90242ab7f8ea6ff39ec38";

Maybe it's better to prefix it with 2505 or 2506 to at least indicate what base version it is? I'm not sure having just a raw commit hash as a version is good...
