From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piper1-gpl: init at 1.3.0
Date: Tue, 15 Jul 2025 18:16:53 +0000
Message-ID: <425484.c3074846646@nixpkgs.nixlore.dev>
In-Reply-To: <425484@nixpkgs.nixlore.dev>
References: <425484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425484#issuecomment-3074846646
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package does not build successfully

## `nixpkgs-review` result for [#425484](https://github.com/NixOS/nixpkgs/pull/425484)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 425484`

Logs: https://github.com/normalcea/nixpkgs-review-gha/actions/runs/16300960385

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- piper1-gpl
- piper1-gpl.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- piper1-gpl
- piper1-gpl.dist

---

Error logs: `aarch64-linux`

piper1-gpl
<pre>    ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/2jwwbi4n4yn3ajwx9nzh514i7wf5kdr4-python3.13-scikit-build-0.18.1/lib/python3.13/site-packages/skbuild/cmaker.py", line 696, in make
    self.make_impl(clargs=clargs, config=config, source_dir=source_dir, install_target=install_target, env=env)
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/2jwwbi4n4yn3ajwx9nzh514i7wf5kdr4-python3.13-scikit-build-0.18.1/lib/python3.13/site-packages/skbuild/cmaker.py", line 741, in make_impl
    raise SKBuildError(msg)

An error occurred while building with CMake.
  Command:
    /nix/store/8w75y8pjpwx0lyp1jswscsarp5qzyylj-cmake-3.31.7/bin/cmake --build . --target install --config Release --
  Install target:
    install
  Source directory:
    /build/source
  Working directory:
    /build/source/_skbuild/linux-aarch64-3.13/cmake-build
Please check the install target is valid and see CMake's output for more information.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- piper1-gpl
- piper1-gpl.dist

---

Error logs: `x86_64-darwin`

piper1-gpl
<pre>    CMAKE_INSTALL_BINDIR
    CMAKE_INSTALL_DOCDIR
    CMAKE_INSTALL_INCLUDEDIR
    CMAKE_INSTALL_INFODIR
    CMAKE_INSTALL_LIBDIR
    CMAKE_INSTALL_LIBEXECDIR
    CMAKE_INSTALL_LOCALEDIR
    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_SBINDIR
    CMAKE_POLICY_DEFAULT_CMP0025

-- Build files have been written to: /nix/build/nix-build-piper1-gpl-1.3.0.drv-0/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
configurePhase completed in 31 seconds
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
/nix/store/k4r2ipc55qrgdf3mc60v4i4qa86rlayh-stdenv-darwin/setup: line 277: cd: /build/source: No such file or directory</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- piper1-gpl
- piper1-gpl.dist

---

Error logs: `aarch64-darwin`

piper1-gpl
<pre>    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_INSTALL_BINDIR
    CMAKE_INSTALL_DOCDIR
    CMAKE_INSTALL_INCLUDEDIR
    CMAKE_INSTALL_INFODIR
    CMAKE_INSTALL_LIBDIR
    CMAKE_INSTALL_LIBEXECDIR
    CMAKE_INSTALL_LOCALEDIR
    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_SBINDIR
    CMAKE_POLICY_DEFAULT_CMP0025

-- Build files have been written to: /nix/build/nix-build-piper1-gpl-1.3.0.drv-0/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
/nix/store/8ncahfy2083zkv8rgmzzndpdqj3yxq2a-stdenv-darwin/setup: line 277: cd: /build/source: No such file or directory</pre>
