From: "picostove" <picostove@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] flang,flang-rt: init for LLVM 21+
Date: Thu, 27 Mar 2025 01:48:56 +0000
Message-ID: <391942.rc2015353967@nixpkgs.nixlore.dev>
In-Reply-To: <391942.rc2008302234@nixpkgs.nixlore.dev>
References: <391942@nixpkgs.nixlore.dev> <391942.rc2008302234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391942#discussion_r2015353967
X-GitHub-Login: picostove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/flang/default.nix b/pkgs/development/compilers/llvm/common/flang/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    "-DLLVM_DIR=${libllvm.dev}/lib/cmake/llvm"
> +    "-DMLIR_TABLEGEN_EXE=${buildLlvmTools.tblgen}/bin/mlir-tblgen"
> +    "-DLLVM_EXTERNAL_LIT=${lit}/bin/lit"
> +    "-DLLVM_LIT_ARGS=-v"
> +    # Tests depend on test libs from MLIR which are only available in a
> +    # build tree.
> +    "-DFLANG_INCLUDE_TESTS=OFF"
> +  ];

Done!
