From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: sed -i 's/--replace /--replace-fail /g'
Date: Wed, 18 Dec 2024 04:58:02 +0000
Message-ID: <356120.c2550339972@nixpkgs.nixlore.dev>
In-Reply-To: <356120@nixpkgs.nixlore.dev>
References: <356120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356120#issuecomment-2550339972
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> also has an issue building at least llvm-19 on darwin
> 
> ```
> llvm> substituteStream() in derivation llvm-19.1.6: ERROR: pattern set\(_install_rpath\ \"@loader_path/../\$\{CMAKE_INSTALL_LIBDIR\}\$\{LLVM_LIBDIR_SUFFIX\}\"\ \$\{extra_libdir\}\) doesn't match anything in f
> ile 'cmake/modules/AddLLVM.cmake'
> ```

doesn't match with llvm-19 or llvm-12
https://github.com/llvm/llvm-project/blob/release/12.x/llvm/cmake/modules/AddLLVM.cmake
