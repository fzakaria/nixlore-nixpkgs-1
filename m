From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv.passthru.tests.opencv4-tests: refactor and fix CUDA tests
Date: Thu, 03 Jul 2025 21:04:29 +0000
Message-ID: <422208.c3033649550@nixpkgs.nixlore.dev>
In-Reply-To: <422208@nixpkgs.nixlore.dev>
References: <422208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422208#issuecomment-3033649550
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 422208`
Commit: `f4fe5e45a0e7248abe2ff45129c68e128731c8ea`

---
### `x86_64-linux`

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 422208 --package opencv.passthru.tests`
Commit: `f4fe5e45a0e7248abe2ff45129c68e128731c8ea`

---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- opencv.passthru.tests.gst-plugins-bad
- opencv.passthru.tests.gst-plugins-bad.dev (opencv.passthru.tests.gst-plugins-bad.dev.dev)
- opencv.passthru.tests.opencv4-tests
- opencv.passthru.tests.pythonEnabled
- opencv.passthru.tests.pythonEnabled.cxxdev (opencv.passthru.tests.pythonEnabled.cxxdev.cxxdev, opencv.passthru.tests.pythonEnabled.cxxdev.package_tests)
- opencv.passthru.tests.pythonEnabled.package_tests (opencv.passthru.tests.pythonEnabled.package_tests.cxxdev, opencv.passthru.tests.pythonEnabled.package_tests.package_tests)
- opencv.passthru.tests.qimgv
- opencv.passthru.tests.withIpp
- opencv.passthru.tests.withIpp.cxxdev (opencv.passthru.tests.withIpp.cxxdev.cxxdev, opencv.passthru.tests.withIpp.cxxdev.package_tests)
- opencv.passthru.tests.withIpp.package_tests (opencv.passthru.tests.withIpp.package_tests.cxxdev, opencv.passthru.tests.withIpp.package_tests.package_tests)

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 422208 --extra-nixpkgs-config '{
  allowAliases = false;
  allowBroken = false;
  allowUnfree = true;
  checkMeta = true;
  contentAddressedByDefault = false;
  cudaCapabilities = [ "8.9" ];
  cudaSupport = true;
}'`
Commit: `f4fe5e45a0e7248abe2ff45129c68e128731c8ea`

---
### `x86_64-linux`

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 422208 --extra-nixpkgs-config '{
  allowAliases = false;
  allowBroken = false;
  allowUnfree = true;
  checkMeta = true;
  contentAddressedByDefault = false;
  cudaCapabilities = [ "8.9" ];
  cudaSupport = true;
}' --package opencv.passthru.tests`
Commit: `f4fe5e45a0e7248abe2ff45129c68e128731c8ea`

---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- opencv.passthru.tests.gst-plugins-bad
- opencv.passthru.tests.gst-plugins-bad.dev (opencv.passthru.tests.gst-plugins-bad.dev.dev)
- opencv.passthru.tests.no-libstdcxx-errors
- opencv.passthru.tests.opencv4-tests
- opencv.passthru.tests.pythonEnabled
- opencv.passthru.tests.pythonEnabled.cxxdev (opencv.passthru.tests.pythonEnabled.cxxdev.cxxdev, opencv.passthru.tests.pythonEnabled.cxxdev.package_tests)
- opencv.passthru.tests.pythonEnabled.package_tests (opencv.passthru.tests.pythonEnabled.package_tests.cxxdev, opencv.passthru.tests.pythonEnabled.package_tests.package_tests)
- opencv.passthru.tests.qimgv
- opencv.passthru.tests.withIpp
- opencv.passthru.tests.withIpp.cxxdev (opencv.passthru.tests.withIpp.cxxdev.cxxdev, opencv.passthru.tests.withIpp.cxxdev.package_tests)
- opencv.passthru.tests.withIpp.package_tests (opencv.passthru.tests.withIpp.package_tests.cxxdev, opencv.passthru.tests.withIpp.package_tests.package_tests)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 422208`
Commit: `f4fe5e45a0e7248abe2ff45129c68e128731c8ea`

---
### `aarch64-linux`

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 422208 --package opencv.passthru.tests`
Commit: `f4fe5e45a0e7248abe2ff45129c68e128731c8ea`

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- opencv.passthru.tests.gst-plugins-bad
- opencv.passthru.tests.gst-plugins-bad.dev (opencv.passthru.tests.gst-plugins-bad.dev.dev)
- opencv.passthru.tests.opencv4-tests
- opencv.passthru.tests.pythonEnabled
- opencv.passthru.tests.pythonEnabled.cxxdev (opencv.passthru.tests.pythonEnabled.cxxdev.cxxdev, opencv.passthru.tests.pythonEnabled.cxxdev.package_tests)
- opencv.passthru.tests.pythonEnabled.package_tests (opencv.passthru.tests.pythonEnabled.package_tests.cxxdev, opencv.passthru.tests.pythonEnabled.package_tests.package_tests)
- opencv.passthru.tests.qimgv
