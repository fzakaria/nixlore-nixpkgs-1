From: "Guillaume Maudoux" <guillaume.maudoux@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/40] bazel_7: rename protobuf test lockfile
Date: Tue, 02 Jan 2024 08:20:10 +0000
Message-ID: <278226.patch.26e754ed654e@nixpkgs.nixlore.dev>
In-Reply-To: <278226@nixpkgs.nixlore.dev>
References: <278226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278226/commits/26e754ed654e215e85d35c8fe70fb378ae6a931b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0c136866975dad66cf9cc6ef796b54311a063fa6)
---
 .../bazel_7/protobuf-test.MODULE.bazel.lock   | 2803 +++++++++++++++++
 .../bazel/bazel_7/protobuf-test.nix           |   12 +-
 .../bazel/bazel_7/tests.MODULE.bazel.lock     | 2803 -----------------
 3 files changed, 2809 insertions(+), 2809 deletions(-)
 create mode 100644 pkgs/development/tools/build-managers/bazel/bazel_7/protobuf-test.MODULE.bazel.lock
 delete mode 100644 pkgs/development/tools/build-managers/bazel/bazel_7/tests.MODULE.bazel.lock

[nixlore: this patch is 457579 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/protobuf-test.MODULE.bazel.lock b/pkgs/development/tools/build-managers/bazel/bazel_7/protobuf-test.MODULE.bazel.lock
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/protobuf-test.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/protobuf-test.nix
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/tests.MODULE.bazel.lock b/pkgs/development/tools/build-managers/bazel/bazel_7/tests.MODULE.bazel.lock

The whole patch: https://github.com/NixOS/nixpkgs/commit/26e754ed654e215e85d35c8fe70fb378ae6a931b.patch
