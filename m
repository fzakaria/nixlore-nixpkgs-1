From: "Noah Santschi-Cooney" <noah@santschi-cooney.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazel: 7.0.2 -> 7.1.0
Date: Wed, 13 Mar 2024 14:03:38 +0000
Message-ID: <295615.patch.1e01835f072e@nixpkgs.nixlore.dev>
In-Reply-To: <295615@nixpkgs.nixlore.dev>
References: <295615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295615/commits/1e01835f072e832806d4e5097856ca21faf9811c
X-GitHub-Login: Strum355
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bazel/bazel_7/MODULE.bazel.lock           | 1748 ++++++++++++++---
 .../bazel/bazel_7/cpp-test-MODULE.bazel.lock  | 1365 ++++++-------
 .../build-managers/bazel/bazel_7/default.nix  |    4 +-
 .../bazel/bazel_7/nix-hacks.patch             |   40 +-
 .../bazel_7/protobuf-test.MODULE.bazel.lock   | 1058 ++++++----
 5 files changed, 2819 insertions(+), 1396 deletions(-)

[nixlore: this patch is 652485 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/MODULE.bazel.lock b/pkgs/development/tools/build-managers/bazel/bazel_7/MODULE.bazel.lock
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/cpp-test-MODULE.bazel.lock b/pkgs/development/tools/build-managers/bazel/bazel_7/cpp-test-MODULE.bazel.lock
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/nix-hacks.patch b/pkgs/development/tools/build-managers/bazel/bazel_7/nix-hacks.patch
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/protobuf-test.MODULE.bazel.lock b/pkgs/development/tools/build-managers/bazel/bazel_7/protobuf-test.MODULE.bazel.lock

The whole patch: https://github.com/NixOS/nixpkgs/commit/1e01835f072e832806d4e5097856ca21faf9811c.patch
