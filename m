From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] extempore: init v0.8.9
Date: Sun, 26 Jan 2025 22:00:55 +0000
Message-ID: <373998.rc1929881087@nixpkgs.nixlore.dev>
In-Reply-To: <373998.patch.9d46e5e055c8@nixpkgs.nixlore.dev>
References: <373998@nixpkgs.nixlore.dev> <373998.patch.9d46e5e055c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373998#discussion_r1929881087
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/extempore/default.nix b/pkgs/development/compilers/extempore/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +    xorg.libXfixes
> +    xorg.libXrender
> +  ];
> +
> +  cmakeFlags = [
> +    "-DLLVM_DIR=${llvm-patched}"
> +    "-DEXT_TERM_SUPPORT=ON"
> +    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}"

This shouldn't be necessary, already handled by the CMake hook
