From: "vietNGit" <vietNGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: wpsoffice
Date: Fri, 20 Jun 2025 16:19:04 +0000
Message-ID: <418474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418474
X-GitHub-Login: vietNGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Try to build wps office package

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/kp528bkw6ksf1y9r2lwk7c2a236r0qam-wpsoffice-11.1.0.11723.drv' failed with exit code 1;
       last 25 log lines:
       >     libc++.so.1 -> found: /nix/store/szj5q510fwbm4rc62mcc49xkzi2wf9qk-wpsoffice-11.1.0.11723/opt/kingsoft/wps-office/office6
       >     libgcc_s.so.1 -> found: /nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib
       > setting RPATH to: /nix/store/szj5q510fwbm4rc62mcc49xkzi2wf9qk-wpsoffice-11.1.0.11723/opt/kingsoft/wps-office/office6:/nix/store/3cic5m22knb2y20fb90y0l0r8sw41mdk-libglvnd-1.7.0/lib:/nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib
       > searching for dependencies of /nix/store/szj5q510fwbm4rc62mcc49xkzi2wf9qk-wpsoffice-11.1.0.11723/opt/kingsoft/wps-office/office6/qt/plugins/imageformats/libqwdp.so
       >     libc++abi.so.1 -> found: /nix/store/szj5q510fwbm4rc62mcc49xkzi2wf9qk-wpsoffice-11.1.0.11723/opt/kingsoft/wps-office/office6
       >     libQt5GuiKso.so.5 -> found: /nix/store/szj5q510fwbm4rc62mcc49xkzi2wf9qk-wpsoffice-11.1.0.11723/opt/kingsoft/wps-office/office6
       >     libQt5CoreKso.so.5 -> found: /nix/store/szj5q510fwbm4rc62mcc49xkzi2wf9qk-wpsoffice-11.1.0.11723/opt/kingsoft/wps-office/office6
       >     libGL.so.1 -> found: /nix/store/3cic5m22knb2y20fb90y0l0r8sw41mdk-libglvnd-1.7.0/lib
       >     libc++.so.1 -> found: /nix/store/szj5q510fwbm4rc62mcc49xkzi2wf9qk-wpsoffice-11.1.0.11723/opt/kingsoft/wps-office/office6
       >     libgcc_s.so.1 -> found: /nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib
       > setting RPATH to: /nix/store/szj5q510fwbm4rc62mcc49xkzi2wf9qk-wpsoffice-11.1.0.11723/opt/kingsoft/wps-office/office6:/nix/store/3cic5m22knb2y20fb90y0l0r8sw41mdk-libglvnd-1.7.0/lib:/nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib
       > auto-patchelf: 11 dependencies could not be satisfied
       > warn: auto-patchelf ignoring missing libQtCore.so.4 wanted by /nix/store/szj5q510fwbm4rc62mcc49xkzi2wf9qk-wpsoffice-11.1.0.11723/opt/kingsoft/wps-office/office6/librpcwpsapi.so
       > warn: auto-patchelf ignoring missing libQtNetwork.so.4 wanted by /nix/store/szj5q510fwbm4rc62mcc49xkzi2wf9qk-wpsoffice-11.1.0.11723/opt/kingsoft/wps-office/office6/librpcwpsapi.so
       > warn: auto-patchelf ignoring missing libQtXml.so.4 wanted by /nix/store/szj5q510fwbm4rc62mcc49xkzi2wf9qk-wpsoffice-11.1.0.11723/opt/kingsoft/wps-office/office6/librpcwpsapi.so
       > warn: auto-patchelf ignoring missing libQtCore.so.4 wanted by /nix/store/szj5q510fwbm4rc62mcc49xkzi2wf9qk-wpsoffice-11.1.0.11723/opt/kingsoft/wps-office/office6/librpcetapi.so
       > warn: auto-patchelf ignoring missing libQtNetwork.so.4 wanted by /nix/store/szj5q510fwbm4rc62mcc49xkzi2wf9qk-wpsoffice-11.1.0.11723/opt/kingsoft/wps-office/office6/librpcetapi.so
       > warn: auto-patchelf ignoring missing libQtXml.so.4 wanted by /nix/store/szj5q510fwbm4rc62mcc49xkzi2wf9qk-wpsoffice-11.1.0.11723/opt/kingsoft/wps-office/office6/librpcetapi.so
       > error: auto-patchelf could not satisfy dependency libxml2.so.2 wanted by /nix/store/szj5q510fwbm4rc62mcc49xkzi2wf9qk-wpsoffice-11.1.0.11723/opt/kingsoft/wps-office/office6/libQt5WebKit.so.5.212.0
       > warn: auto-patchelf ignoring missing libQtCore.so.4 wanted by /nix/store/szj5q510fwbm4rc62mcc49xkzi2wf9qk-wpsoffice-11.1.0.11723/opt/kingsoft/wps-office/office6/librpcwppapi.so
       > warn: auto-patchelf ignoring missing libQtNetwork.so.4 wanted by /nix/store/szj5q510fwbm4rc62mcc49xkzi2wf9qk-wpsoffice-11.1.0.11723/opt/kingsoft/wps-office/office6/librpcwppapi.so
       > warn: auto-patchelf ignoring missing libQtXml.so.4 wanted by /nix/store/szj5q510fwbm4rc62mcc49xkzi2wf9qk-wpsoffice-11.1.0.11723/opt/kingsoft/wps-office/office6/librpcwppapi.so
       > warn: auto-patchelf ignoring missing libkappessframework.so wanted by /nix/store/szj5q510fwbm4rc62mcc49xkzi2wf9qk-wpsoffice-11.1.0.11723/opt/kingsoft/wps-office/office6/addons/pdfbatchcompression/libpdfbatchcompressionapp.so
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       For full logs, run:
         nix log /nix/store/kp528bkw6ksf1y9r2lwk7c2a236r0qam-wpsoffice-11.1.0.11723.drv
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.15.2, NixOS, 25.11 (Xantusia), 25.11.20250617.9e83b64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/ny8c07vsrfwcb1c4i3jcpbi3qi4w9wy6-source

### Notify maintainers

@Ninlives @Th0rgal @wineee @pokon548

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
GitHub: https://github.com/NixOS/nixpkgs/issues/418474
