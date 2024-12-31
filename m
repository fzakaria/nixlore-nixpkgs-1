From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppcheck: improve and skip failing tests on darwin
Date: Tue, 31 Dec 2024 14:03:38 +0000
Message-ID: <369673.c2566479438@nixpkgs.nixlore.dev>
In-Reply-To: <369673@nixpkgs.nixlore.dev>
References: <369673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369673#issuecomment-2566479438
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 369673`

---
### `x86_64-linux`

  :fast_forward: 12 packages marked as broken and skipped:

- rocmPackages.migraphx
- rocmPackages.mivisionx
- rocmPackages.mivisionx-cpu
- rocmPackages.mivisionx-hip
- rocmPackages_5.mivisionx
- rocmPackages_5.mivisionx-cpu
- rocmPackages_5.mivisionx-hip
- rocmPackages_5.mivisionx-opencl
- rocmPackages_6.migraphx
- rocmPackages_6.mivisionx
- rocmPackages_6.mivisionx-cpu
- rocmPackages_6.mivisionx-hip

  :x: 1 package failed to build:

- rocmPackages_5.migraphx

  :white_check_mark: 8 packages built:

- ayatana-indicator-display
- cppcheck
- cppcheck.man
- libcangjie
- libsForQt5.kdev-php (plasma5Packages.kdev-php)
- libsForQt5.kdev-python (plasma5Packages.kdev-python)
- libsForQt5.kdevelop (plasma5Packages.kdevelop)
- libsForQt5.kdevelop-unwrapped (plasma5Packages.kdevelop-unwrapped)

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- rocmPackages.migraphx
- rocmPackages_5.migraphx
- rocmPackages_6.migraphx

  :white_check_mark: 8 packages built:

- ayatana-indicator-display
- cppcheck
- cppcheck.man
- libcangjie
- libsForQt5.kdev-php (plasma5Packages.kdev-php)
- libsForQt5.kdev-python (plasma5Packages.kdev-python)
- libsForQt5.kdevelop (plasma5Packages.kdevelop)
- libsForQt5.kdevelop-unwrapped (plasma5Packages.kdevelop-unwrapped)

---
### `x86_64-darwin`

  :white_check_mark: 3 packages built:

- cppcheck
- cppcheck.man
- libcangjie

---
### `aarch64-darwin`

  :white_check_mark: 3 packages built:

- cppcheck
- cppcheck.man
- libcangjie
