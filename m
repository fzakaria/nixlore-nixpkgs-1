From: "opeik" <opeik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `python312Packages.ufmt` on macOS
Date: Fri, 26 Jul 2024 07:04:09 +0000
Message-ID: <330094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330094
X-GitHub-Login: opeik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
- Run: `nix shell github:nixos/nixpkgs#python312Packages.ufmt`

### Build log

Click here for logs...
```console
❯ nix shell github:nixos/nixpkgs#python312Packages.ufmt
error: builder for '/nix/store/648hbxmphwgqb80aaw763ynkadrjwqa2-python3.12-ruff-api-0.0.6.drv' failed with exit code 1;
       last 25 log lines:
       >    Compiling rustc-hash v1.1.0
       >    Compiling tiny-keccak v2.0.2
       >    Compiling anstream v0.6.13
       >    Compiling unicode_names2_generator v1.2.2
       >    Compiling terminal_size v0.3.0
       >    Compiling pin-project-lite v0.2.14
       >    Compiling ruff_text_size v0.0.0 (https://github.com/astral-sh/ruff.git?tag=v0.3.7#2e37cf6b)
       >    Compiling target-lexicon v0.12.14
       >    Compiling heck v0.5.0
       >    Compiling clap_lex v0.7.0
       >    Compiling strsim v0.11.1
       >    Compiling unicode_names2 v1.2.2
       >    Compiling clap_builder v4.5.2
       > error: linking with `/nix/store/k8mrxviw965lv59hqbln3297jwfffm2w-clang-wrapper-16.0.6/bin/cc` failed: exit status: 1
       >   |
       >   = note: env -u IPHONEOS_DEPLOYMENT_TARGET -u TVOS_DEPLOYMENT_TARGET LC_ALL="C" PATH="/nix/store/8wjjv08wbm62l74xbn6nh3w48xv44hfl-rustc-1.78.0/lib/rustlib/aarch64-apple-darwin/bin:/nix/store/3swy1vadi125g0c1vxqp8ykdr749803j-python3-3.12.4/bin:/nix/store/70bd5mb57g9b9nsyyskkmpyr3a2nnzan-python3.12-wheel-0.43.0/bin:/nix/store/hqmqfyizjfw8n8g8kmcd0pizga7dga6x-cargo-1.78.0/bin:/nix/store/36zaxlgxqljgcsn54p2c25pncazpwnkl-maturin-1.6.0/bin:/nix/store/ljcsv86sz9jajcirz4b0bpwhbn9xfhm6-rustc-wrapper-1.78.0/bin:/nix/store/k8mrxviw965lv59hqbln3297jwfffm2w-clang-wrapper-16.0.6/bin:/nix/store/vyvqd807xcvljycncgpnzscgwspifm74-clang-16.0.6/bin:/nix/store/pldbvp0p2z2pa76h17g797vvk201155r-coreutils-9.5/bin:/nix/store/a2wi2mmlljl9xnhxrmy40zp9dcl72546-cctools-binutils-darwin-wrapper-973.0.1/bin:/nix/store/y627qxz7qhscidi7c0r2lzzcd0pwg71z-cctools-binutils-darwin-973.0.1/bin:/nix/store/pldbvp0p2z2pa76h17g797vvk201155r-coreutils-9.5/bin:/nix/store/c25fglhsgdlz1f9a65i3vz322wypfh3h-findutils-4.10.0/bin:/nix/store/p7530lxbnv8skvs44sjpg73nwi744yb0-diffutils-3.10/bin:/nix/store/784lk2i72i7q4c0dpl1ig5dr9y9q9spr-gnused-4.9/bin:/nix/store/hcildd3gk5rr3ld6k9zwi5rxk2pq9c17-gnugrep-3.11/bin:/nix/store/v91lg28v8cf7b7xwblc8l1167psarji6-gawk-5.2.2/bin:/nix/store/yj6m46w8yzc7missw9f4yfmvx1ai9c4q-gnutar-1.35/bin:/nix/store/v4ykvwfaj5sx99dxzsx3m66rix5f7g0s-gzip-1.13/bin:/nix/store/gw9ps4037al7ccccb7yq8hfapmp6xq8z-bzip2-1.0.8-bin/bin:/nix/store/c4301v1sjrp1779626h44pl91jbnpn5r-gnumake-4.4.1/bin:/nix/store/spyn2n8l9ca1pkqn20l40l424xmqwda4-bash-5.2p26/bin:/nix/store/jis2zvqwsjr7c9i4n48avrqfjcqki9hr-patch-2.7.6/bin:/nix/store/2ix8n2873iib59yp7is3grmrmlx8sv2p-xz-5.6.2-bin/bin:/nix/store/cnb7qaqj61vldzk88hcc8fhwad4ifn0x-file-5.45/bin" VSLANG="1033" ZERO_AR_DATE="1" "/nix/store/k8mrxviw965lv59hqbln3297jwfffm2w-clang-wrapper-16.0.6/bin/cc" "-arch" "arm64" "/private/tmp/nix-build-python3.12-ruff-api-0.0.6.drv-0/rustcawYuqW/symbols.o" "/private/tmp/nix-build-python3.12-ruff-api-0.0.6.drv-0/source/target/release/build/unicode_names2-53e2b323ffb41bdf/build_script_build-53e2b323ffb41bdf.build_script_build.9abde5a184a8c885-cgu.0.rcgu.o" "/private/tmp/nix-build-python3.12-ruff-api-0.0.6.drv-0/source/target/release/build/unicode_names2-53e2b323ffb41bdf/build_script_build-53e2b323ffb41bdf.4iqz20sunww63cnr.rcgu.o" "-L" "/private/tmp/nix-build-python3.12-ruff-api-0.0.6.drv-0/source/target/release/deps" "-L" "/nix/store/8wjjv08wbm62l74xbn6nh3w48xv44hfl-rustc-1.78.0/lib/rustlib/aarch64-apple-darwin/lib" "/private/tmp/nix-build-python3.12-ruff-api-0.0.6.drv-0/source/target/release/deps/libunicode_names2_generator-cd51b5172a5700c6.rlib" "/private/tmp/nix-build-python3.12-ruff-api-0.0.6.drv-0/source/target/release/deps/libphf_codegen-2b5d6c52eb22b3a3.rlib" "/private/tmp/nix-build-python3.12-ruff-api-0.0.6.drv-0/source/target/release/deps/libphf_generator-2eb6324738a235b8.rlib" "/private/tmp/nix-build-python3.12-ruff-api-0.0.6.drv-0/source/target/release/deps/libphf_shared-39a8c5e03b9497ef.rlib" "/private/tmp/nix-build-python3.12-ruff-api-0.0.6.drv-0/source/target/release/deps/libsiphasher-0c2e2c974b12bf40.rlib" "/private/tmp/nix-build-python3.12-ruff-api-0.0.6.drv-0/source/target/release/deps/librand-012a69bcc55e09bc.rlib" "/private/tmp/nix-build-python3.12-ruff-api-0.0.6.drv-0/source/target/release/deps/librand_chacha-81a3b2a9f75ed48e.rlib" "/private/tmp/nix-build-python3.12-ruff-api-0.0.6.drv-0/source/target/release/deps/libppv_lite86-979d5edae4cb144e.rlib" "/private/tmp/nix-build-python3.12-ruff-api-0.0.6.drv-0/source/target/release/deps/librand_core-858ed84579bf10bb.rlib" "/private/tmp/nix-build-python3.12-ruff-api-0.0.6.drv-0/source/target/release/deps/libgetrandom-c899be6884d706db.rlib" "/private/tmp/nix-build-python3.12-ruff-api-0.0.6.drv-0/source/target/release/deps/liblibc-0f598a6d7f12b92d.rlib" "/private/tmp/nix-build-python3.12-ruff-api-0.0.6.drv-0/source/target/release/deps/libcfg_if-dc256f65e7b20f63.rlib" "/nix/store/8wjjv08wbm62l74xbn6nh3w48xv44hfl-rustc-1.78.0/lib/rustlib/aarch64-apple-darwin/lib/libstd-d6e51b3bbd334265.rlib" "/nix/store/8wjjv08wbm62l74xbn6nh3w48xv44hfl-rustc-1.78.0/lib/rustlib/aarch64-apple-darwin/lib/libpanic_unwind-0f2a5911fa21d87a.rlib" "/nix/store/8wjjv08wbm62l74xbn6nh3w48xv44hfl-rustc-1.78.0/lib/rustlib/aarch64-apple-darwin/lib/libobject-86e290f7490a791d.rlib" "/nix/store/8wjjv08wbm62l74xbn6nh3w48xv44hfl-rustc-1.78.0/lib/rustlib/aarch64-apple-darwin/lib/libmemchr-9b82f33599ca738a.rlib" "/nix/store/8wjjv08wbm62l74xbn6nh3w48xv44hfl-rustc-1.78.0/lib/rustlib/aarch64-apple-darwin/lib/libaddr2line-84fc479479bded84.rlib" "/nix/store/8wjjv08wbm62l74xbn6nh3w48xv44hfl-rustc-1.78.0/lib/rustlib/aarch64-apple-darwin/lib/libgimli-3be3729cd3c8f396.rlib" "/nix/store/8wjjv08wbm62l74xbn6nh3w48xv44hfl-rustc-1.78.0/lib/rustlib/aarch64-apple-darwin/lib/librustc_demangle-ebf0f3c8a86e752e.rlib" "/nix/store/8wjjv08wbm62l74xbn6nh3w48xv44hfl-rustc-1.78.0/lib/rustlib/aarch64-apple-darwin/lib/libstd_detect-74907d73fd61ae28.rlib" "/nix/store/8wjjv08wbm62l74xbn6nh3w48xv44hfl-rustc-1.78.0/lib/rustlib/aarch64-apple-darwin/lib/libhashbrown-bd3dd6828931a0b6.rlib" "/nix/store/8wjjv08wbm62l74xbn6nh3w48xv44hfl-rustc-1.78.0/lib/rustlib/aarch64-apple-darwin/lib/librustc_std_workspace_alloc-41edf3419b7e5ae8.rlib" "/nix/store/8wjjv08wbm62l74xbn6nh3w48xv44hfl-rustc-1.78.0/lib/rustlib/aarch64-apple-darwin/lib/libminiz_oxide-e307dabadceebfcf.rlib" "/nix/store/8wjjv08wbm62l74xbn6nh3w48xv44hfl-rustc-1.78.0/lib/rustlib/aarch64-apple-darwin/lib/libadler-4e1ba150622d0a61.rlib" "/nix/store/8wjjv08wbm62l74xbn6nh3w48xv44hfl-rustc-1.78.0/lib/rustlib/aarch64-apple-darwin/lib/libunwind-73b19368531b66fd.rlib" "/nix/store/8wjjv08wbm62l74xbn6nh3w48xv44hfl-rustc-1.78.0/lib/rustlib/aarch64-apple-darwin/lib/libcfg_if-76719a01d1cc9c4f.rlib" "/nix/store/8wjjv08wbm62l74xbn6nh3w48xv44hfl-rustc-1.78.0/lib/rustlib/aarch64-apple-darwin/lib/liblibc-53bd696953e99fd2.rlib" "/nix/store/8wjjv08wbm62l74xbn6nh3w48xv44hfl-rustc-1.78.0/lib/rustlib/aarch64-apple-darwin/lib/liballoc-f51707d35ab311f9.rlib" "/nix/store/8wjjv08wbm62l74xbn6nh3w48xv44hfl-rustc-1.78.0/lib/rustlib/aarch64-apple-darwin/lib/librustc_std_workspace_core-06d7419e1f24c28c.rlib" "/nix/store/8wjjv08wbm62l74xbn6nh3w48xv44hfl-rustc-1.78.0/lib/rustlib/aarch64-apple-darwin/lib/libcore-89d69664384f02c5.rlib" "/nix/store/8wjjv08wbm62l74xbn6nh3w48xv44hfl-rustc-1.78.0/lib/rustlib/aarch64-apple-darwin/lib/libcompiler_builtins-5645560dbf68a27a.rlib" "-lc" "-lm" "-liconv" "-lSystem" "-lc" "-lm" "-L" "/nix/store/8wjjv08wbm62l74xbn6nh3w48xv44hfl-rustc-1.78.0/lib/rustlib/aarch64-apple-darwin/lib" "-o" "/private/tmp/nix-build-python3.12-ruff-api-0.0.6.drv-0/source/target/release/build/unicode_names2-53e2b323ffb41bdf/build_script_build-53e2b323ffb41bdf" "-Wl,-dead_strip" "-nodefaultlibs"
       >   = note: ld: library not found for -liconv
       >           clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
       >
       >
       > error: could not compile `unicode_names2` (build script) due to 1 previous error
       > warning: build failed, waiting for other jobs to finish...
       > 💥 maturin failed
       >   Caused by: Failed to build a native library through cargo
       >   Caused by: Cargo build finished with "exit status: 101": `env -u CARGO PYO3_ENVIRONMENT_SIGNATURE="cpython-3.12-64bit" PYO3_PYTHON="/nix/store/3swy1vadi125g0c1vxqp8ykdr749803j-python3-3.12.4/bin/python3" PYTHON_SYS_EXECUTABLE="/nix/store/3swy1vadi125g0c1vxqp8ykdr749803j-python3-3.12.4/bin/python3" "cargo" "rustc" "--jobs" "8" "--features" "pyo3/extension-module" "--target" "aarch64-apple-darwin" "--message-format" "json-render-diagnostics" "--offline" "--manifest-path" "/private/tmp/nix-build-python3.12-ruff-api-0.0.6.drv-0/source/Cargo.toml" "--release" "--lib" "--" "-C" "link-arg=-undefined" "-C" "link-arg=dynamic_lookup" "-C" "link-args=-Wl,-install_name,@rpath/ruff_api._rust.cpython-312-darwin.so" "-C" "link-arg=-s"`
       For full logs, run 'nix log /nix/store/648hbxmphwgqb80aaw763ynkadrjwqa2-python3.12-ruff-api-0.0.6.drv'.
error: 1 dependencies of derivation '/nix/store/9c50507xwai0m9s3q8clvqsjq0f9vyd1-python3.12-ufmt-2.7.0.drv' failed to build
```
### Additional context

For some reason, `pkgs.libiconv` isn't being added to the dependencies [like it should](https://github.com/NixOS/nixpkgs/blob/4a8e77c70685d5bb20aaafe1422888e33b4ae9f2/pkgs/development/compilers/rust/rustc.nix#L244). No idea why.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix run nixpkgs#nix-info -- -m
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.23.1`
 - channels(opeik): `"darwin"`
 - channels(root): `"nixpkgs-21.11pre321137.8e1eab9eae4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330094
