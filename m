From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libclc: absorb into llvmPackages
Date: Wed, 22 Nov 2023 19:51:49 +0000
Message-ID: <263956.c1823425022@nixpkgs.nixlore.dev>
In-Reply-To: <263956@nixpkgs.nixlore.dev>
References: <263956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263956#issuecomment-1823425022
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/269270

```
error: attribute 'libclc' missing

       at /home/artturin/nixgits/my-nixpkgs/pkgs/development/compilers/llvm/16/libclc/default.nix:36:55:

           35|     substituteInPlace CMakeLists.txt \
           36|       --replace 'COMMAND prepare_builtins' 'COMMAND ${buildPackages.libclc.dev}/bin/prepare_builtins'
             |                                                       ^
           37|   '';
```
