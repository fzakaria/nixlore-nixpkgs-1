From: "bebugz" <bebugz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: amnezia-vpn: fails to build
Date: Wed, 23 Apr 2025 09:13:21 +0000
Message-ID: <401074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401074
X-GitHub-Login: bebugz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Unable to build package anymore (regression)

### Steps to reproduce

build package

### Expected behaviour

package built successfully

### Screenshots

_No response_

### Relevant log output

```console
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qbytearray.h:501:22: note: declared here
  501 |     inline qsizetype count() const noexcept { return size(); }
      |                      ^~~~~
[ 28%] Building CXX object client/3rd/SortFilterProxyModel/CMakeFiles/SortFilterProxyModel.dir/sorters/sortercontainer.cpp.o
[ 28%] Building CXX object client/3rd/SortFilterProxyModel/CMakeFiles/SortFilterProxyModel.dir/sorters/rolesorter.cpp.o
[ 29%] Building CXX object client/3rd/SortFilterProxyModel/CMakeFiles/SortFilterProxyModel.dir/sorters/stringsorter.cpp.o
[ 29%] Building CXX object client/3rd/SortFilterProxyModel/CMakeFiles/SortFilterProxyModel.dir/sorters/expressionsorter.cpp.o
[ 30%] Building CXX object client/3rd/SortFilterProxyModel/CMakeFiles/SortFilterProxyModel.dir/sorters/sortersqmltypes.cpp.o
[ 30%] Building CXX object client/3rd/SortFilterProxyModel/CMakeFiles/SortFilterProxyModel.dir/proxyroles/proxyrole.cpp.o
[ 30%] Building CXX object client/3rd/SortFilterProxyModel/CMakeFiles/SortFilterProxyModel.dir/proxyroles/proxyrolecontainer.cpp.o
[ 31%] Building CXX object client/3rd/SortFilterProxyModel/CMakeFiles/SortFilterProxyModel.dir/proxyroles/joinrole.cpp.o
[ 31%] Building CXX object client/3rd/SortFilterProxyModel/CMakeFiles/SortFilterProxyModel.dir/proxyroles/switchrole.cpp.o
[ 32%] Building CXX object client/3rd/SortFilterProxyModel/CMakeFiles/SortFilterProxyModel.dir/proxyroles/expressionrole.cpp.o
make[1]: *** [CMakeFiles/Makefile2:619: service/server/CMakeFiles/AmneziaVPN-service.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 32%] Building CXX object client/3rd/SortFilterProxyModel/CMakeFiles/SortFilterProxyModel.dir/proxyroles/proxyrolesqmltypes.cpp.o
[ 33%] Building CXX object client/3rd/SortFilterProxyModel/CMakeFiles/SortFilterProxyModel.dir/proxyroles/singlerole.cpp.o
[ 33%] Building CXX object client/3rd/SortFilterProxyModel/CMakeFiles/SortFilterProxyModel.dir/proxyroles/regexprole.cpp.o
[ 33%] Building CXX object client/3rd/SortFilterProxyModel/CMakeFiles/SortFilterProxyModel.dir/sorters/filtersorter.cpp.o
[ 34%] Building CXX object client/3rd/SortFilterProxyModel/CMakeFiles/SortFilterProxyModel.dir/proxyroles/filterrole.cpp.o
[ 34%] Building CXX object client/3rd/SortFilterProxyModel/CMakeFiles/SortFilterProxyModel.dir/utils/utils.cpp.o
[ 34%] Built target SortFilterProxyModel
make: *** [Makefile:136: all] Error 2
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.23, NixOS, 25.05 (Warbler), 25.05.20250412.2631b0b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/5ds20jm3x2s4z7wn3581r6lc9ybmh45b-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/401074
