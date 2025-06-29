From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladybird: 0-unstable-2025-06-18 -> 0-unstable-2025-06-27
Date: Sun, 29 Jun 2025 09:46:08 +0000
Message-ID: <420704.c3016493975@nixpkgs.nixlore.dev>
In-Reply-To: <420704@nixpkgs.nixlore.dev>
References: <420704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420704#issuecomment-3016493975
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 420704`

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/15953876351

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ladybird

---

Error logs: `x86_64-darwin`

ladybird
<pre>--   Found libavcodec, version 61.19.101
-- Checking for module 'libavformat'
--   Found libavformat, version 61.7.100
-- Checking for module 'libavutil'
--   Found libavutil, version 59.39.100
-- Could NOT find unofficial-skia (missing: unofficial-skia_DIR)
CMake Error at Libraries/LibWeb/CMakeLists.txt:6 (find_package):
  Could not find a package configuration file provided by "unofficial-angle"
  with any of the following names:

    unofficial-angleConfig.cmake
    unofficial-angle-config.cmake

  Add the installation prefix of "unofficial-angle" to CMAKE_PREFIX_PATH or
  set "unofficial-angle_DIR" to a directory containing one of the above
  files.  If "unofficial-angle" provides a separate development package or
  SDK, be sure it has been installed.

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ladybird

---

Error logs: `aarch64-darwin`

ladybird
<pre>--   Found libavcodec, version 61.19.101
-- Checking for module 'libavformat'
--   Found libavformat, version 61.7.100
-- Checking for module 'libavutil'
--   Found libavutil, version 59.39.100
-- Could NOT find unofficial-skia (missing: unofficial-skia_DIR)
CMake Error at Libraries/LibWeb/CMakeLists.txt:6 (find_package):
  Could not find a package configuration file provided by "unofficial-angle"
  with any of the following names:

    unofficial-angleConfig.cmake
    unofficial-angle-config.cmake

  Add the installation prefix of "unofficial-angle" to CMAKE_PREFIX_PATH or
  set "unofficial-angle_DIR" to a directory containing one of the above
  files.  If "unofficial-angle" provides a separate development package or
  SDK, be sure it has been installed.

-- Configuring incomplete, errors occurred!</pre>
