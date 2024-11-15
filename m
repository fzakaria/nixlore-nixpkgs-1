From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golem: init at 1.0.26
Date: Fri, 15 Nov 2024 19:47:33 +0000
Message-ID: <344289.c2479808810@nixpkgs.nixlore.dev>
In-Reply-To: <344289@nixpkgs.nixlore.dev>
References: <344289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344289#issuecomment-2479808810
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: failed to run custom build command for `kill_tree v0.2.4`

Caused by:
  process didn't exit successfully: `/private/tmp/nix-build-golem-1.0.26.drv-0/source/target/release/build/kill_tree-3c2c65a9ff0e72f8/build-script-build` (exit status: 101)
  --- stdout
  cargo:rerun-if-env-changed=TARGET
  cargo:rerun-if-env-changed=BINDGEN_EXTRA_CLANG_ARGS_aarch64-apple-darwin
  cargo:rerun-if-env-changed=BINDGEN_EXTRA_CLANG_ARGS_aarch64_apple_darwin
  cargo:rerun-if-env-changed=BINDGEN_EXTRA_CLANG_ARGS

  --- stderr
  thread 'main' panicked at /private/tmp/nix-build-golem-1.0.26.drv-0/cargo-vendor-dir/bindgen-0.69.5/lib.rs:622:31:
  Unable to find libclang: "couldn't find any valid shared libraries matching: ['libclang.dylib'], set the `LIBCLANG_PATH` environment variable to a path where one of these files can be found (invalid: [])"
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
