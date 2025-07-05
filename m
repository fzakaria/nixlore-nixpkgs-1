From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf_29: fix build by pinning abseil to 202407
Date: Sat, 05 Jul 2025 13:10:45 +0000
Message-ID: <422705.c3038908909@nixpkgs.nixlore.dev>
In-Reply-To: <422705@nixpkgs.nixlore.dev>
References: <422705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422705#issuecomment-3038908909
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 422705 --package google-cloud-cpp`
Commit: `1e2891ac71b879b085ac1a2046b343fce8a0ec88`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- google-cloud-cpp

---

Error logs: `x86_64-linux`

google-cloud-cpp
<pre>    * An ALIAS target is missing.

Call Stack (most recent call first):
  /nix/store/52ya5pm3gg76sr55i78rdk56ly7v11d7-protobuf-29.5/lib/cmake/protobuf/protobuf-config.cmake:16 (include)
  cmake/FindgRPC.cmake:72 (find_package)
  CMakeLists.txt:223 (find_package)

-- Generating done (4.1s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_C_COMPILER
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025
    PROTOC_EXE
    Protobuf_PROTOC_EXE

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>
