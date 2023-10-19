From: "Guillaume Maudoux" <guillaume.maudoux@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/40] bazel_7: cleanup unused files
Date: Thu, 19 Oct 2023 22:05:02 +0000
Message-ID: <262152.patch.a4cf97e41569@nixpkgs.nixlore.dev>
In-Reply-To: <262152@nixpkgs.nixlore.dev>
References: <262152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262152/commits/a4cf97e4156929c657987a7dfe2a1febebb0201c
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bazel_7/extra_toolchains_precedence.patch |   13 -
 .../bazel/bazel_7/os_detect.patch             |   63 -
 .../bazel/bazel_7/patched_sources.nix         |   40 -
 .../bazel/bazel_7/required-hashes.json        |  218 --
 .../bazel/bazel_7/serialize_nulls.patch       |   12 -
 .../bazel/bazel_7/src-deps.json               | 2247 -----------------
 .../build-managers/bazel/bazel_7/tmp.patch    |   60 -
 .../bazel_7/toolchain_better_debug.patch      |  157 --
 .../bazel/bazel_7/toolchain_group_debug.patch |  271 --
 .../bazel/bazel_7/update-srcDeps.py           |   54 -
 10 files changed, 3135 deletions(-)
 delete mode 100644 pkgs/development/tools/build-managers/bazel/bazel_7/extra_toolchains_precedence.patch
 delete mode 100644 pkgs/development/tools/build-managers/bazel/bazel_7/os_detect.patch
 delete mode 100644 pkgs/development/tools/build-managers/bazel/bazel_7/patched_sources.nix
 delete mode 100644 pkgs/development/tools/build-managers/bazel/bazel_7/required-hashes.json
 delete mode 100644 pkgs/development/tools/build-managers/bazel/bazel_7/serialize_nulls.patch
 delete mode 100644 pkgs/development/tools/build-managers/bazel/bazel_7/src-deps.json
 delete mode 100644 pkgs/development/tools/build-managers/bazel/bazel_7/tmp.patch
 delete mode 100644 pkgs/development/tools/build-managers/bazel/bazel_7/toolchain_better_debug.patch
 delete mode 100644 pkgs/development/tools/build-managers/bazel/bazel_7/toolchain_group_debug.patch
 delete mode 100755 pkgs/development/tools/build-managers/bazel/bazel_7/update-srcDeps.py

[nixlore: this patch is 266654 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/extra_toolchains_precedence.patch b/pkgs/development/tools/build-managers/bazel/bazel_7/extra_toolchains_precedence.patch
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/os_detect.patch b/pkgs/development/tools/build-managers/bazel/bazel_7/os_detect.patch
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/patched_sources.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/patched_sources.nix
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/required-hashes.json b/pkgs/development/tools/build-managers/bazel/bazel_7/required-hashes.json
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/serialize_nulls.patch b/pkgs/development/tools/build-managers/bazel/bazel_7/serialize_nulls.patch
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/src-deps.json b/pkgs/development/tools/build-managers/bazel/bazel_7/src-deps.json
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/tmp.patch b/pkgs/development/tools/build-managers/bazel/bazel_7/tmp.patch
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/toolchain_better_debug.patch b/pkgs/development/tools/build-managers/bazel/bazel_7/toolchain_better_debug.patch
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/toolchain_group_debug.patch b/pkgs/development/tools/build-managers/bazel/bazel_7/toolchain_group_debug.patch
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/update-srcDeps.py b/pkgs/development/tools/build-managers/bazel/bazel_7/update-srcDeps.py

The whole patch: https://github.com/NixOS/nixpkgs/commit/a4cf97e4156929c657987a7dfe2a1febebb0201c.patch
