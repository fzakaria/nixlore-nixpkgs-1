From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages.libc: init at 20.0.0-unstable-2024-12-08
Date: Mon, 23 Dec 2024 06:48:34 +0000
Message-ID: <363449.rc1895321884@nixpkgs.nixlore.dev>
In-Reply-To: <363449.rc1894970684@nixpkgs.nixlore.dev>
References: <363449@nixpkgs.nixlore.dev> <363449.rc1894970684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363449#discussion_r1895321884
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libc/default.nix b/pkgs/development/compilers/llvm/common/libc/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +
> +  nativeBuildInputs =
> +    [
> +      cmake
> +      python3
> +    ]
> +    ++ (lib.optional (lib.versionAtLeast release_version "15") ninja)
> +    ++ (lib.optional finalAttrs.passthru.isFullBuild python3Packages.pyyaml);

Fixed
