From: "dimkauzh" <dimkauzh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: slade
Date: Sat, 29 Mar 2025 23:28:51 +0000
Message-ID: <394467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394467
X-GitHub-Login: dimkauzh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Installing slade from the nixos-unstable branch immediately brings up this error. I've also tried Staging-next but still the same error

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/hnbmar3rb9pzfxljbx2rslv1zka96iyh-slade-3.2.6.drv' failed with exit code 1;
       last 25 log lines:
       > to the PKG_CONFIG_PATH environment variable
       > Package 'sysprof-capture-4', required by 'glib-2.0', not found
       > Package sysprof-capture-4 was not found in the pkg-config search path.
       > Perhaps you should add the directory containing `sysprof-capture-4.pc'
       > to the PKG_CONFIG_PATH environment variable
       > Package 'sysprof-capture-4', required by 'glib-2.0', not found
       > Package sysprof-capture-4 was not found in the pkg-config search path.
       > Perhaps you should add the directory containing `sysprof-capture-4.pc'
       > to the PKG_CONFIG_PATH environment variable
       > Package 'sysprof-capture-4', required by 'glib-2.0', not found
       > -- Found FluidSynth: /nix/store/y0ba88bmk7l9kqhbcmpd8l4fykvgn1dq-fluidsynth-2.4.3/lib/libfluidsynth.so
       > -- Found FreeImage: /nix/store/2030jcxd307xwmwcb1h0x8jaqdxywa2f-freeimage-3.18.0-unstable-2024-04-18/lib/libfreeimage.so
       > -- SFML: Could not locate : SFML_SYSTEM_LIBRARY_SHARED_NONDEBUG
       > -- SFML: Could not locate : SFML_AUDIO_LIBRARY_SHARED_NONDEBUG
       > -- SFML: Could not locate : SFML_WINDOW_LIBRARY_SHARED_NONDEBUG
       > -- SFML: Could not locate : SFML_NETWORK_LIBRARY_SHARED_NONDEBUG
       > -- SFML: Could not locate : SFML_SYSTEM_LIBRARY_SHARED_NONDEBUG
       > CMake Error at cmake/find_modules/FindSFML.cmake:204 (MESSAGE):
       >   Components of SFML are missing!
       > Call Stack (most recent call first):
       >   cmake/unix.cmake:113 (find_package)
       >   src/CMakeLists.txt:42 (include)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/hnbmar3rb9pzfxljbx2rslv1zka96iyh-slade-3.2.6.drv'.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.7-zen1, NixOS, 25.05 (Warbler), 25.05.20250319.a84ebe2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/1728d3jg85mkz2w2cvk6vi74i30fn6x7-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/394467
