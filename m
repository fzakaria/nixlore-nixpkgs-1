From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig_0_12: init
Date: Fri, 19 Apr 2024 21:15:44 +0000
Message-ID: <305395.rc1572967927@nixpkgs.nixlore.dev>
In-Reply-To: <305395.patch.3b5257d01b15@nixpkgs.nixlore.dev>
References: <305395@nixpkgs.nixlore.dev> <305395.patch.3b5257d01b15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305395#discussion_r1572967927
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/0.12.nix b/pkgs/development/compilers/zig/0.12.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  hash = "sha256-RNZiUZtaKXoab5kFrDij6YCAospeVvlLWheTc3FGMks=";
> +
> +  outputs = [ "out" "doc" ];
> +
> +  cmakeFlags = [
> +    # file RPATH_CHANGE could not write new RPATH
> +    "-DCMAKE_SKIP_BUILD_RPATH=ON"

nit: could use the cmake functions in lib for these
