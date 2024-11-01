From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: 0.5.1-unstable-2024-08-09
Date: Fri, 01 Nov 2024 11:00:40 +0000
Message-ID: <352838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352838
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Try to build lldap.

### Build log
```
   Compiling wasm-bindgen-cli v0.2.84 (/build/wasm-bindgen-cli-0.2.84.tar.gz)
error: older versions of the `wasm-bindgen` crate will be incompatible with future versions of Rust; please update to `wasm-bindgen` v0.2.88
  |
  = warning: this was previously accepted by the compiler but is being phased out; it will become a hard error in a future release!
  = note: for more information, see issue #71871 <https://github.com/rust-lang/rust/issues/71871>
  = note: `#[deny(wasm_c_abi)]` on by default

error: could not compile `wasm-bindgen-cli` (bin "wasm-bindgen") due to 2 previous errors
warning: build failed, waiting for other jobs to finish...
error: builder for '/nix/store/bccjjbzm36sdvzq9m691q4x9zvf7wgjb-wasm-bindgen-cli-0.2.84.drv' failed with exit code 101
error: 1 dependencies of derivation '/nix/store/nxqd1h05qa8n76k359ncdvqhvh33py7b-lldap-frontend-0.5.1-unstable-2024-08-09.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y48m3ivldd725qcbprgg4zr2ag5b9c0k-lldap-0.5.1-unstable-2024-08-09.drv' failed to build
```
### Additional context

LLDAP has pinned wasm-bindgen-cli dependency.

### Notify maintainers

@bendlas

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.5-zen1, NixOS, 24.11 (Vicuna), 24.11.20241031.20499cc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"nixos-21.03pre260389.ac02f26980f"`
 - nixpkgs: `/nix/store/fwzviv076mcim4lcll8alk246wk2acws-source`
```
Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352838
