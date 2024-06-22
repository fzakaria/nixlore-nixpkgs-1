From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: fix building with llvm
Date: Sat, 22 Jun 2024 20:09:11 +0000
Message-ID: <320432.c2184175147@nixpkgs.nixlore.dev>
In-Reply-To: <320432@nixpkgs.nixlore.dev>
References: <320432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320432#issuecomment-2184175147
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On x86_64-linux I'm getting:

```
       >   = note: /nix/store/wwfrj9kvfi14xclc38qfwm71ah6aawdh-binutils-2.41/bin/ld: cannot find -lstdc++: No such file or directory
       >           clang: error: linker command failed with exit code 1 (use -v to see invocation)
       >           
       >
       > error: could not compile `rustix` (build script) due to 1 previous error
       > error: linking with `/nix/store/pyhikk3r5zr1h5mg06k94j9bsl2lgyqv-x86_64-unknown-linux-gnu-clang-wrapper-17.0.6/bin/x86_64-unknown-linux-gnu-clang` failed: exit status: 1
```
