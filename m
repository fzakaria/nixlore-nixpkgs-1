From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: binaryninja-free
Date: Sat, 21 Jun 2025 07:40:36 +0000
Message-ID: <418655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418655
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

build `nixpkgs#binaryninja-free`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/ksk61k0hyi2p04m63hdl1vl9lrayn35q-binaryninja-free-5.0.7486.drv' failed with exit code 1;
       last 25 log lines:
       >     liblldb.so.19.1 -> found: /nix/store/3wvjw57kamll46z7pbxsgsfxnxdn0rix-binaryninja-free-5.0.7486/plugins/lldb/lib
       >     libstdc++.so.6 -> found: /nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib
       >     libgcc_s.so.1 -> found: /nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib
       > setting RPATH to: /nix/store/3wvjw57kamll46z7pbxsgsfxnxdn0rix-binaryninja-free-5.0.7486/plugins/lldb/lib:/nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib:/nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib
       > setting interpreter of /nix/store/3wvjw57kamll46z7pbxsgsfxnxdn0rix-binaryninja-free-5.0.7486/plugins/lldb/bin/lldb-server
       > searching for dependencies of /nix/store/3wvjw57kamll46z7pbxsgsfxnxdn0rix-binaryninja-free-5.0.7486/plugins/lldb/bin/lldb-server
       >     libz.so.1 -> found: /nix/store/vx438ll7xvv9q5ns8mqpphsg2dxg9yi9-zlib-1.3.1/lib
       >     libstdc++.so.6 -> found: /nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib
       >     libgcc_s.so.1 -> found: /nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib
       > setting RPATH to: /nix/store/vx438ll7xvv9q5ns8mqpphsg2dxg9yi9-zlib-1.3.1/lib:/nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib:/nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib
       > setting interpreter of /nix/store/3wvjw57kamll46z7pbxsgsfxnxdn0rix-binaryninja-free-5.0.7486/plugins/lldb/bin/lldb-argdumper
       > searching for dependencies of /nix/store/3wvjw57kamll46z7pbxsgsfxnxdn0rix-binaryninja-free-5.0.7486/plugins/lldb/bin/lldb-argdumper
       >     libstdc++.so.6 -> found: /nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib
       >     libgcc_s.so.1 -> found: /nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib
       > setting RPATH to: /nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib:/nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib
       > searching for dependencies of /nix/store/3wvjw57kamll46z7pbxsgsfxnxdn0rix-binaryninja-free-5.0.7486/plugins/lldb/lib/liblldb.so.19.1
       >     libxml2.so.2 -> not found!
       >     libz.so.1 -> found: /nix/store/vx438ll7xvv9q5ns8mqpphsg2dxg9yi9-zlib-1.3.1/lib
       >     libstdc++.so.6 -> found: /nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib
       >     libgcc_s.so.1 -> found: /nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib
       > setting RPATH to: /nix/store/vx438ll7xvv9q5ns8mqpphsg2dxg9yi9-zlib-1.3.1/lib:/nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib:/nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib
       > auto-patchelf: 1 dependencies could not be satisfied
       > error: auto-patchelf could not satisfy dependency libxml2.so.2 wanted by /nix/store/3wvjw57kamll46z7pbxsgsfxnxdn0rix-binaryninja-free-5.0.7486/plugins/lldb/lib/liblldb.so.19.1
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       For full logs, run 'nix log /nix/store/ksk61k0hyi2p04m63hdl1vl9lrayn35q-binaryninja-free-5.0.7486.drv'.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2, NixOS, 25.11 (Xantusia), 25.11.20250617.9e83b64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/user/.config/nix/nix.conf:/nix/store/kvs3x1a3h4sv1r99dip9xb72sh455dga-plasma-workspace-6.3.5/etc/xdg/nix/nix.conf:/nix/store/c3fj0gznjvi97dwjzpv9d4j57qyf7h64-kglobalacceld-6.3.5/etc/xdg/nix/nix.conf:/nix/store/v5n8f3fixqyfx6kcrryw0lzgkgbqkjxq-baloo-6.14.0/etc/xdg/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/nix/store/kvs3x1a3h4sv1r99dip9xb72sh455dga-plasma-workspace-6.3.5/etc/xdg/nix/nix.conf:/nix/store/c3fj0gznjvi97dwjzpv9d4j57qyf7h64-kglobalacceld-6.3.5/etc/xdg/nix/nix.conf:/nix/store/v5n8f3fixqyfx6kcrryw0lzgkgbqkjxq-baloo-6.14.0/etc/xdg/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/user/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/user/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/user/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/user/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/yfw4hy2j8qyzxaqgbfyc33fhy276mgsg-lix-2.93.0/share`
 - nixpkgs: `/nix/store/ny8c07vsrfwcb1c4i3jcpbi3qi4w9wy6-source`


### Notify maintainers

@spencerpogo

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/418655
