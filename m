From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_19.libclc: fix cross compilation
Date: Mon, 23 Dec 2024 13:55:16 +0000
Message-ID: <366701.c2559753983@nixpkgs.nixlore.dev>
In-Reply-To: <366701@nixpkgs.nixlore.dev>
References: <366701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366701#issuecomment-2559753983
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That didn't build for me:
```
[2903/3039] Generating builtins.opt.clspv--.bc
/nix/store/ypkf4zwhgja2b0sd9mvhwzycn4kx0ldq-llvm-19.1.5/bin/opt: WARNING: failed to create target machine for 'spir-unknown-unknown': unable to get target for 'spir-unknown-unknown', see --version and --triple.
[2904/3039] Generating clspv--.bc
FAILED: clspv--.bc /build/libclc-src-19.1.5/libclc/build/clspv--.bc 
cd /build/libclc-src-19.1.5/libclc/build && prepare_builtins -o clspv--.bc builtins.opt.clspv--.bc
/bin/sh: prepare_builtins: not found
[2905/3039] Generating builtins.opt.clspv64--.bc
/nix/store/ypkf4zwhgja2b0sd9mvhwzycn4kx0ldq-llvm-19.1.5/bin/opt: WARNING: failed to create target machine for 'spir64-unknown-unknown': unable to get target for 'spir64-unknown-unknown', see --version and --triple.
[...]
ninja: build stopped: subcommand failed.
```
