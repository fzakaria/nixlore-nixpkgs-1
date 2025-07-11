From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-wallpaperengine: 0-unstable-2024-11-08 -> 0-unstable-2025-05-17
Date: Fri, 11 Jul 2025 21:34:13 +0000
Message-ID: <422800.c3063917545@nixpkgs.nixlore.dev>
In-Reply-To: <422800@nixpkgs.nixlore.dev>
References: <422800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422800#issuecomment-3063917545
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 422800`
Commit: `ca865c3d0d2542fcaeebbabef0438032d2c2b3db`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- linux-wallpaperengine

---

Error logs: `x86_64-linux`

linux-wallpaperengine
<pre>

-- Extracting /build/source/build/cef/cef_binary_135.0.17+gcbc1c5b+chromium-135.0.7049.52_linux64.tar.bz2...
CMake Error at CMakeLists.txt:102 (find_package):
  By not providing "FindCEF.cmake" in CMAKE_MODULE_PATH this project has
  asked CMake to find a package configuration file provided by "CEF", but
  CMake did not find one.

  Could not find a package configuration file provided by "CEF" with any of
  the following names:

    CEFConfig.cmake
    cef-config.cmake

  Add the installation prefix of "CEF" to CMAKE_PREFIX_PATH or set "CEF_DIR"
  to a directory containing one of the above files.  If "CEF" provides a
  separate development package or SDK, be sure it has been installed.

-- Configuring incomplete, errors occurred!</pre>
