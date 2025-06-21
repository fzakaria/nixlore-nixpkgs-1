From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vscode-extensions.ms-dotnettools.csdevkit
Date: Sat, 21 Jun 2025 07:44:07 +0000
Message-ID: <418657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418657
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Steps to reproduce

try to build `vscode-extensions.ms-dotnettools.csdevkit`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/x8ap5piynbxlvgxzv9izai192cda3zqh-vscode-extension-ms-dotnettools-csdevkit-1.20.35.drv' failed with exit code 1;
       last 25 log lines:
       >     libstdc++.so.6 -> found: /nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib
       >     libgcc_s.so.1 -> found: /nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib
       > setting RPATH to: /nix/store/ppxfllzvl2b03x4ahqkyf6v6hiqf0hix-krb5-1.21.3-lib/lib:/nix/store/iqyknh55lw1ynrljd3l29c1i1h7vx4rd-icu4c-76.1/lib:/nix/store/byx7ahs386pskh8d5sdkrkpscfz9yyjp-openssl-3.4.1/lib:/nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib:/nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib
       > setting interpreter of /nix/store/k74zw36ssw2xxhpwwjxx8q5vr4b08gid-vscode-extension-ms-dotnettools-csdevkit-1.20.35/share/vscode/extensions/ms-dotnettools.csdevkit/components/vs-green-server/platforms/linux-x64/node_modules/@microsoft/visualstudio-controller.linux-x64/Microsoft.VisualStudio.Code.ServiceController
       > searching for dependencies of /nix/store/k74zw36ssw2xxhpwwjxx8q5vr4b08gid-vscode-extension-ms-dotnettools-csdevkit-1.20.35/share/vscode/extensions/ms-dotnettools.csdevkit/components/vs-green-server/platforms/linux-x64/node_modules/@microsoft/visualstudio-controller.linux-x64/Microsoft.VisualStudio.Code.ServiceController
       >     libgssapi_krb5.so -> found: /nix/store/ppxfllzvl2b03x4ahqkyf6v6hiqf0hix-krb5-1.21.3-lib/lib
       >     libicui18n.so -> found: /nix/store/iqyknh55lw1ynrljd3l29c1i1h7vx4rd-icu4c-76.1/lib
       >     libicuuc.so -> found: /nix/store/iqyknh55lw1ynrljd3l29c1i1h7vx4rd-icu4c-76.1/lib
       >     libssl.so -> found: /nix/store/byx7ahs386pskh8d5sdkrkpscfz9yyjp-openssl-3.4.1/lib
       >     libstdc++.so.6 -> found: /nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib
       >     libgcc_s.so.1 -> found: /nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib
       > setting RPATH to: /nix/store/ppxfllzvl2b03x4ahqkyf6v6hiqf0hix-krb5-1.21.3-lib/lib:/nix/store/iqyknh55lw1ynrljd3l29c1i1h7vx4rd-icu4c-76.1/lib:/nix/store/byx7ahs386pskh8d5sdkrkpscfz9yyjp-openssl-3.4.1/lib:/nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib:/nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib
       > setting interpreter of /nix/store/k74zw36ssw2xxhpwwjxx8q5vr4b08gid-vscode-extension-ms-dotnettools-csdevkit-1.20.35/share/vscode/extensions/ms-dotnettools.csdevkit/components/vs-green-server/platforms/linux-x64/node_modules/@microsoft/visualstudio-server.linux-x64/Microsoft.VisualStudio.Code.Server
       > searching for dependencies of /nix/store/k74zw36ssw2xxhpwwjxx8q5vr4b08gid-vscode-extension-ms-dotnettools-csdevkit-1.20.35/share/vscode/extensions/ms-dotnettools.csdevkit/components/vs-green-server/platforms/linux-x64/node_modules/@microsoft/visualstudio-server.linux-x64/Microsoft.VisualStudio.Code.Server
       >     libgssapi_krb5.so -> found: /nix/store/ppxfllzvl2b03x4ahqkyf6v6hiqf0hix-krb5-1.21.3-lib/lib
       >     libicui18n.so -> found: /nix/store/iqyknh55lw1ynrljd3l29c1i1h7vx4rd-icu4c-76.1/lib
       >     libicuuc.so -> found: /nix/store/iqyknh55lw1ynrljd3l29c1i1h7vx4rd-icu4c-76.1/lib
       >     libssl.so -> found: /nix/store/byx7ahs386pskh8d5sdkrkpscfz9yyjp-openssl-3.4.1/lib
       >     libstdc++.so.6 -> found: /nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib
       >     libgcc_s.so.1 -> found: /nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib
       > setting RPATH to: /nix/store/ppxfllzvl2b03x4ahqkyf6v6hiqf0hix-krb5-1.21.3-lib/lib:/nix/store/iqyknh55lw1ynrljd3l29c1i1h7vx4rd-icu4c-76.1/lib:/nix/store/byx7ahs386pskh8d5sdkrkpscfz9yyjp-openssl-3.4.1/lib:/nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib:/nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib
       > auto-patchelf: 1 dependencies could not be satisfied
       > error: auto-patchelf could not satisfy dependency libxml2.so.2 wanted by /nix/store/k74zw36ssw2xxhpwwjxx8q5vr4b08gid-vscode-extension-ms-dotnettools-csdevkit-1.20.35/share/vscode/extensions/ms-dotnettools.csdevkit/components/vs-code-coverage/platforms/linux-x64/node_modules/@microsoft/coverage-services.linux-x64/ubuntu/x64/libInstrumentationEngine.so
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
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

@GGG-KILLER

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
GitHub: https://github.com/NixOS/nixpkgs/issues/418657
