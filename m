From: "Guillaume Maudoux" <guillaume.maudoux@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/40] bazel_7: cleanup unused files
Date: Tue, 02 Jan 2024 08:20:09 +0000
Message-ID: <278226.patch.9f5fc1190f28@nixpkgs.nixlore.dev>
In-Reply-To: <278226@nixpkgs.nixlore.dev>
References: <278226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278226/commits/9f5fc1190f28f57ef69a4e8bf1686d87c9db2633
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a4cf97e4156929c657987a7dfe2a1febebb0201c)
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

[nixlore: this patch is 266723 bytes, so its hunks are left out. The file headers below are complete.]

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

The whole patch: https://github.com/NixOS/nixpkgs/commit/9f5fc1190f28f57ef69a4e8bf1686d87c9db2633.patch
