From: "lz37" <lz37@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdePackages.applet-window-buttons6 can't be built
Date: Mon, 17 Feb 2025 04:58:13 +0000
Message-ID: <382742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382742
X-GitHub-Login: lz37
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

applet-window-buttons can‘t build

### Steps to reproduce

just add to environment.systemPackages 

### Expected behaviour

applet-window-buttons should be built

### Screenshots

_No response_

### Relevant log output

```console
error: builder for '/nix/store/44msjcgmimzbn2ckw6m5nyb10bp5fz3v-applet-window-buttons6-0.13.0.drv' failed with exit code 1;
       last 25 log lines:
       > -- Looking for gethostbyname - found
       > -- Looking for connect
       > -- Looking for connect - found
       > -- Looking for remove
       > -- Looking for remove - found
       > -- Looking for shmat
       > -- Looking for shmat - found
       > CMake Error at CMakeLists.txt:19 (find_package):
       >   By not providing "FindKDecoration2.cmake" in CMAKE_MODULE_PATH this project
       >   has asked CMake to find a package configuration file provided by
       >   "KDecoration2", but CMake did not find one.
       >
       >   Could not find a package configuration file provided by "KDecoration2"
       >   (requested version 5.90) with any of the following names:
       >
       >     KDecoration2Config.cmake
       >     kdecoration2-config.cmake
       >
       >   Add the installation prefix of "KDecoration2" to CMAKE_PREFIX_PATH or set
       >   "KDecoration2_DIR" to a directory containing one of the above files.  If
       >   "KDecoration2" provides a separate development package or SDK, be sure it
       >   has been installed.
       >
       > 
       > -- Configuring incomplete, errors occurred!
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.1-zen1, NixOS, 25.05 (Warbler), 25.05.20250210.64e75cd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/zbvf6xwri9kvf42xl3vai3mx8jry6ax8-source`

### Notify maintainers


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
GitHub: https://github.com/NixOS/nixpkgs/issues/382742
