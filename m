From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: envoy
Date: Thu, 02 Jan 2025 09:24:08 +0000
Message-ID: <370146.c2567479102@nixpkgs.nixlore.dev>
In-Reply-To: <370146@nixpkgs.nixlore.dev>
References: <370146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370146#issuecomment-2567479102
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Facing another error when trying to build the deps:

```
       > Error: Failed to generate features
       >
       > Caused by:
       >     Failed to run cargo tree: exit status: 101
       >
       > ERROR: Error computing the main repository mapping: no such package '@dynamic_modules_rust_sdk_crate_index//': Command [/build/output/external/cargo_bazel_bootstrap/release/cargo-bazel, "splice", "--output-dir", /build/output/external/dynamic_modules_rust_sdk_crate_index/splicing-output, "--splicing-manifest", /build/output/external/dynamic_modules_rust_sdk_crate_index/splicing_manifest.json, "--config", /build/output/external/dynamic_modules_rust_sdk_crate_index/cargo-bazel.json, "--cargo", /build/source/bazel/nix/cargo, "--rustc", /build/source/bazel/nix/rustc, "--cargo-lockfile", /build/source/source/extensions/dynamic_modules/sdk/rust/Cargo.lock] failed with exit code 1.
       > STDOUT ------------------------------------------------------------------------
       >
       > STDERR ------------------------------------------------------------------------
       >
       > error: failed to run `rustc` to learn about target-specific information
       >
       > Caused by:
       >   process didn't exit successfully: `/build/.tmplgBIxB/cargo_tree_rustc_wrapper.sh /build/source/bazel/nix/rustc - --crate-name ___ --print=file-names --target aarch64-fuchsia --crate-type bin --crate-type rlib --crate-type dylib --crate-type cdylib --crate-type staticlib --crate-type proc-macro --print=sysroot --print=split-debuginfo --print=crate-name --print=cfg` (exit status: 1)
       >   --- stderr
       >   error: Error loading target specification: Could not find specification for target "aarch64-fuchsia". Run `rustc --print target-list` for a list of built-in targets
```
