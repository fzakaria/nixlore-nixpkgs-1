From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Thu, 07 Mar 2024 12:42:52 +0000
Message-ID: <284010.c1983430617@nixpkgs.nixlore.dev>
In-Reply-To: <284010@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#issuecomment-1983430617
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried compiling version `125.3` and got the following error when compiling `tree-sitter`:
```log
error: couldn't read /build/cargo-vendor-dir/tree-sitter-0.20.100/binding_rust/../../cli/src/generate/templates/alloc.h: No such file or directory (os error 2)
  --> /build/cargo-vendor-dir/tree-sitter-0.20.100/binding_rust/lib.rs:47:32
   |
47 | pub const ALLOC_HEADER: &str = include_str!("../../cli/src/generate/templates/alloc.h");
   |                                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
   |
   = note: this error originates in the macro `include_str` (in Nightly builds, run with -Z macro-backtrace for more info)

error: could not compile `tree-sitter` (lib) due to previous error
warning: build failed, waiting for other jobs to finish...
error: builder for '/nix/store/62q22p4dq6in7nph6p5jc4pmqsyh7c90-zed-0.125.3.drv' failed with exit code 101
error: 1 dependencies of derivation '/nix/store/275bcxl68nz6sf19nnkhdb90g6wghs2z-system-path.drv' failed to build
```
