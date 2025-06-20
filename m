From: "mrdev023" <mrdev023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode-extensions.ms-dotnettools.csdevkit: Failed to build
Date: Fri, 20 Jun 2025 20:04:51 +0000
Message-ID: <418521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418521
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Nixpkgs: rev 08f22084e6085d19bcfb4be30d1ca76ecb96fe54


### Steps to reproduce

Set os to my revision and build the package

### Expected behaviour

Build success

### Screenshots

_No response_

### Relevant log output

```console
warning: Git tree '/home/florian/Projets/Perso/nixos' is dirty
error: builder for '/nix/store/x8ap5piynbxlvgxzv9izai192cda3zqh-vscode-extension-ms-dotnettools-csdevkit-1.20.35.drv' failed with exit code 1;
       last 25 log lines:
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
       > searching for dependencies of /nix/store/k74zw36ssw2xxhpwwjxx8q5vr4b08gid-vscode-extension-ms-dotnettools-csdevkit-1.20.35/share/vscode/extensions/ms-dotnettools.csdevkit/components/vs-code-coverage/platforms/linux-x64/node_modules/@microsoft/coverage-services.linux-x64/ubuntu/x64/libInstrumentationEngine.so
       >     libstdc++.so.6 -> found: /nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib
       >     libxml2.so.2 -> not found!
       >     libgcc_s.so.1 -> found: /nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib
       > setting RPATH to: /nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib:/nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib
       > searching for dependencies of /nix/store/k74zw36ssw2xxhpwwjxx8q5vr4b08gid-vscode-extension-ms-dotnettools-csdevkit-1.20.35/share/vscode/extensions/ms-dotnettools.csdevkit/components/vs-code-coverage/platforms/linux-x64/node_modules/@microsoft/coverage-services.linux-x64/ubuntu/x64/libCoverageInstrumentationMethod.so
       >     libstdc++.so.6 -> found: /nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib
       >     libgcc_s.so.1 -> found: /nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib
       > setting RPATH to: /nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib:/nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib
       > auto-patchelf: 1 dependencies could not be satisfied
       > error: auto-patchelf could not satisfy dependency libxml2.so.2 wanted by /nix/store/k74zw36ssw2xxhpwwjxx8q5vr4b08gid-vscode-extension-ms-dotnettools-csdevkit-1.20.35/share/vscode/extensions/ms-dotnettools.csdevkit/components/vs-code-coverage/platforms/linux-x64/node_modules/@microsoft/coverage-services.linux-x64/ubuntu/x64/libInstrumentationEngine.so
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       For full logs, run:
         nix log /nix/store/x8ap5piynbxlvgxzv9izai192cda3zqh-vscode-extension-ms-dotnettools-csdevkit-1.20.35.drv
```

All logs 

[logs.txt](https://github.com/user-attachments/files/20842574/logs.txt)

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2-zen1, NixOS, 25.11 (Xantusia), 25.11.20250613.ee930f9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source`


### Notify maintainers

@GGG-KILLER 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/418521
