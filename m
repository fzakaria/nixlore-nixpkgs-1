From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] openmpi & pmix: fix build & evaluation on Darwin
Date: Thu, 08 Aug 2024 08:07:11 +0000
Message-ID: <333016.c2275207775@nixpkgs.nixlore.dev>
In-Reply-To: <333016@nixpkgs.nixlore.dev>
References: <333016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333016#issuecomment-2275207775
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could see that 😅 
But in that case, shouldn't we target staging ?

 2a167e8411e95c0c7667140019598b63ab383427 says:
```
openmpi> evaling implicit 'postInstall' string hook
openmpi> handling mpiCC
openmpi> handling mpic++
openmpi> handling mpicxx
openmpi> handling mpicc
openmpi> handling mpif77
openmpi> handling mpif90
openmpi> handling mpifort
openmpi> handling shmemCC
openmpi> handling shmemc++
openmpi> handling shmemcxx
openmpi> handling shmemcc
openmpi> handling shmemf77
openmpi> handling shmemf90
openmpi> handling shmemfort
openmpi> handling oshCC
openmpi> handling oshc++
openmpi> handling oshcxx
openmpi> handling oshcc
openmpi> handling oshf77
openmpi> handling oshf90
openmpi> handling oshfort
openmpi> substituteStream() in derivation openmpi-5.0.5: WARNING: pattern compiler=g++ doesn't match anything in file '/nix/store/qsc9z9ax0wjd0lhd6rmk7sgfx6vpi9is-openmpi-5.0.5/share/openmpi/mpic++-wrapper-data.txt'
openmpi> substituteStream() in derivation openmpi-5.0.5: WARNING: pattern compiler=gcc doesn't match anything in file '/nix/store/qsc9z9ax0wjd0lhd6rmk7sgfx6vpi9is-openmpi-5.0.5/share/openmpi/mpicc-wrapper-data.txt'
openmpi> substitute(): ERROR: file '/nix/store/qsc9z9ax0wjd0lhd6rmk7sgfx6vpi9is-openmpi-5.0.5/share/openmpi/shmemc++-wrapper-data.txt' does not exist
openmpi> /nix/store/28j5bkydq5fpiy2pllanssqdnk65an0z-stdenv-darwin/setup: line 203: pop_var_context: head of shell_variables not a function context
