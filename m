From: "activexray" <activexray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] enzyme: init at 0.0.165
Date: Thu, 21 Nov 2024 17:00:31 +0000
Message-ID: <319163.rc1852527214@nixpkgs.nixlore.dev>
In-Reply-To: <319163.rc1851573841@nixpkgs.nixlore.dev>
References: <319163@nixpkgs.nixlore.dev> <319163.rc1851573841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319163#discussion_r1852527214
X-GitHub-Login: activexray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/enzyme/package.nix b/pkgs/by-name/en/enzyme/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    llvm
> +    libclang
> +  ];
> +
> +  cmakeFlags = [
> +    "-S../enzyme"
> +    "-DLLVM_DIR=${llvmPackages.llvm.dev}"
> +    "-DClang_DIR=${llvmPackages.libclang.dev}"

But tbf I am quite confused on all of the different ways clang/llvm are packaged
