From: "Guillaume Maudoux" <guillaume.maudoux@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/40] bazel_7: rename protobuf test lockfile
Date: Thu, 19 Oct 2023 22:05:03 +0000
Message-ID: <262152.patch.0c136866975d@nixpkgs.nixlore.dev>
In-Reply-To: <262152@nixpkgs.nixlore.dev>
References: <262152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262152/commits/0c136866975dad66cf9cc6ef796b54311a063fa6
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bazel_7/protobuf-test.MODULE.bazel.lock   | 2803 +++++++++++++++++
 .../bazel/bazel_7/protobuf-test.nix           |   12 +-
 .../bazel/bazel_7/tests.MODULE.bazel.lock     | 2803 -----------------
 3 files changed, 2809 insertions(+), 2809 deletions(-)
 create mode 100644 pkgs/development/tools/build-managers/bazel/bazel_7/protobuf-test.MODULE.bazel.lock
 delete mode 100644 pkgs/development/tools/build-managers/bazel/bazel_7/tests.MODULE.bazel.lock

[nixlore: this patch is 457510 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/protobuf-test.MODULE.bazel.lock b/pkgs/development/tools/build-managers/bazel/bazel_7/protobuf-test.MODULE.bazel.lock
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/protobuf-test.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/protobuf-test.nix
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/tests.MODULE.bazel.lock b/pkgs/development/tools/build-managers/bazel/bazel_7/tests.MODULE.bazel.lock

The whole patch: https://github.com/NixOS/nixpkgs/commit/0c136866975dad66cf9cc6ef796b54311a063fa6.patch
