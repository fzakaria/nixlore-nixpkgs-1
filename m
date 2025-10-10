From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sapling: 0.2.20240718 -> 0.2.20250521
Date: Fri, 10 Oct 2025 17:42:55 +0000
Message-ID: <416822.c3391479094@nixpkgs.nixlore.dev>
In-Reply-To: <416822@nixpkgs.nixlore.dev>
References: <416822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416822#issuecomment-3391479094
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 416822`
Commit: `7d2ff6bca8c6d81d6153bf3d42a4324984743448`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- sapling
- sapling.dist

  :white_check_mark: 1 package built:

- nixpkgs-manual

---

Error logs: `x86_64-linux`

sapling
<pre>  cargo:rerun-if-env-changed=ARFLAGS
  ARFLAGS = None
  cargo:rerun-if-env-changed=HOST_ARFLAGS
  HOST_ARFLAGS = None
  cargo:rerun-if-env-changed=ARFLAGS_x86_64_unknown_linux_gnu
  ARFLAGS_x86_64_unknown_linux_gnu = None
  cargo:rerun-if-env-changed=ARFLAGS_x86_64-unknown-linux-gnu
  ARFLAGS_x86_64-unknown-linux-gnu = None
  cargo:rustc-link-lib=static=zstd
  cargo:rustc-link-search=native=/build/source/eden/scm/build/cargo-target/release/build/zstd-sys-1bdc51f5ccd744fb/out
  cargo:root=/build/source/eden/scm/build/cargo-target/release/build/zstd-sys-1bdc51f5ccd744fb/out
  cargo:include=/build/cargo-vendor-dir/zstd-sys-2.0.15+zstd.1.5.7/zstd/lib

  --- stderr

  thread &#x27;main&#x27; panicked at /build/cargo-vendor-dir/bindgen-0.71.1/lib.rs:604:27:
  Unable to find libclang: &quot;couldn&#x27;t find any valid shared libraries matching: [&#x27;libclang.so&#x27;, &#x27;libclang-*.so&#x27;, &#x27;libclang.so.*&#x27;, &#x27;libclang-*.so.*&#x27;], set the `LIBCLANG_PATH` environment variable to a path where one of these files can be found (invalid: [])&quot;
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: `sapling-dag` (lib) generated 8 warningsg, libgit2-sys(...
error: compilation of Rust target &#x27;hgmain&#x27; failed] 573/782: libgit2-sys(build)          </pre>

</details
