From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git: update to 19.0.0-unstable-2024-04-07
Date: Fri, 12 Apr 2024 06:50:12 +0000
Message-ID: <302489.c2051100883@nixpkgs.nixlore.dev>
In-Reply-To: <302489@nixpkgs.nixlore.dev>
References: <302489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302489#issuecomment-2051100883
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And I think I'll tick the x86_64-darwin checkbox after that.

```
$ nix-build -A llvmPackages_git --argstr system x86_64-darwin --keep-going                                                                                                     master ✱
/nix/store/0crjhnlimbaf0wns8yppixb8chf8zmgg-llvm-binutils-wrapper-19.0.0-unstable-2024-04-07
/nix/store/ff8vqp2np7q9557zygcmim1524rbiw3b-llvm-binutils-19.0.0-unstable-2024-04-07
/nix/store/8lbyvqnvnfsym2dzvy9x6glv2dh6y417-llvm-binutils-wrapper-19.0.0-unstable-2024-04-07
/nix/store/p80yli6z7msfyfhax4c66w8vz3hqzfla-clang-wrapper-19.0.0-unstable-2024-04-07
/nix/store/iydljbhgmna6ihpizknp9j9j2d2zamz7-clang-manpages-19.0.0-unstable-2024-04-07
/nix/store/wj6dwlzdyv9ivjrdmpd2b3zi5cahp3q3-clang-19.0.0-unstable-2024-04-07
/nix/store/0bgnf8w5cqgyw1km827dj46payck8pqx-clang-wrapper-19.0.0-unstable-2024-04-07
/nix/store/6wg8lndkifi66qvmjqil53fsalj28z8l-clang-wrapper-19.0.0-unstable-2024-04-07
/nix/store/0azmm128fqs9yam3mdchxi1hsrh3db2i-clang-wrapper-19.0.0-unstable-2024-04-07
/nix/store/6v3jxp0rrhzy5vh2ba8bcv7p1pxp266d-clang-wrapper-19.0.0-unstable-2024-04-07
/nix/store/76sp3invkwwqf769w3q3mj4h61ymfwka-clang-wrapper-19.0.0-unstable-2024-04-07
/nix/store/rsxrix69z9vbi5f2sf08fk0xalq8yp7z-compiler-rt-libc-19.0.0-unstable-2024-04-07
/nix/store/rsxrix69z9vbi5f2sf08fk0xalq8yp7z-compiler-rt-libc-19.0.0-unstable-2024-04-07
/nix/store/jnkb625id3rya4sxyv8abfmq6i9a1rs3-libcxx-19.0.0-unstable-2024-04-07
/nix/store/lmd3vp0815dj3xc699kriimg4nl5xkad-stdenv-darwin
/nix/store/0bqqpwqwbwaa9rwwpzzx09kj70w5d4xm-llvm-19.0.0-unstable-2024-04-07
/nix/store/m27jv90w9rjb12nj342iv9czlckn53g1-clang-wrapper-19.0.0-unstable-2024-04-07
/nix/store/y8fxvirbah6da1ws2ym6n62hffdd2c20-libunwind-19.0.0-unstable-2024-04-07
/nix/store/dnh9cmnj5qdy3yklxlivasxzh36r9wwx-lld-19.0.0-unstable-2024-04-07
/nix/store/8xrgjj0vj7axrksnnzb9z32jr69ma14y-lldb-19.0.0-unstable-2024-04-07
/nix/store/s0i3j03arhar4gyyz7z1k22ff0jbw10a-lldb-manpages-19.0.0-unstable-2024-04-07
/nix/store/195xvsw8dmj593h1n87mpj9v9x7s60nb-llvm-manpages-19.0.0-unstable-2024-04-07
/nix/store/3zbl0k9a08zf5vwj474wgwjap675r7jy-mlir-19.0.0-unstable-2024-04-07
/nix/store/gi0zgzgmyq65rpf4wcz4hnbzkm6ly5ba-openmp-19.0.0-unstable-2024-04-07
/nix/store/lmd3vp0815dj3xc699kriimg4nl5xkad-stdenv-darwin
```
