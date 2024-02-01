From: "Noah Santschi-Cooney" <noah@santschi-cooney.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazel: 7.0.0 -> 7.0.2
Date: Thu, 01 Feb 2024 13:20:35 +0000
Message-ID: <285544.patch.ef302f8c2aeb@nixpkgs.nixlore.dev>
In-Reply-To: <285544@nixpkgs.nixlore.dev>
References: <285544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285544/commits/ef302f8c2aeb21afbe0ce3b45ac320b646fede7e
X-GitHub-Login: Strum355
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bazel/bazel_7/MODULE.bazel.lock           |   12 +-
 .../bazel/bazel_7/cpp-test-MODULE.bazel.lock  | 2328 +++++++++++++++--
 .../build-managers/bazel/bazel_7/default.nix  |    4 +-
 .../bazel_7/protobuf-test.MODULE.bazel.lock   |   95 +-
 4 files changed, 2210 insertions(+), 229 deletions(-)

[nixlore: this patch is 263447 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/MODULE.bazel.lock b/pkgs/development/tools/build-managers/bazel/bazel_7/MODULE.bazel.lock
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/cpp-test-MODULE.bazel.lock b/pkgs/development/tools/build-managers/bazel/bazel_7/cpp-test-MODULE.bazel.lock
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/protobuf-test.MODULE.bazel.lock b/pkgs/development/tools/build-managers/bazel/bazel_7/protobuf-test.MODULE.bazel.lock

The whole patch: https://github.com/NixOS/nixpkgs/commit/ef302f8c2aeb21afbe0ce3b45ac320b646fede7e.patch
