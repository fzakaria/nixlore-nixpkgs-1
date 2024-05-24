From: "Malte Poll" <1780588+malt3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bazel_7: update lockfiles
Date: Fri, 24 May 2024 12:46:23 +0000
Message-ID: <314279.patch.0654331ff5b1@nixpkgs.nixlore.dev>
In-Reply-To: <314279@nixpkgs.nixlore.dev>
References: <314279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314279/commits/0654331ff5b1018dd82f6a2c8ed2d5771793f5b6
X-GitHub-Login: malt3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bazel/bazel_7/MODULE.bazel.lock           | 1786 +++++++----------
 .../bazel/bazel_7/cpp-test-MODULE.bazel.lock  |  931 +++++----
 .../bazel_7/protobuf-test.MODULE.bazel.lock   |   14 +-
 3 files changed, 1197 insertions(+), 1534 deletions(-)

[nixlore: this patch is 444431 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/MODULE.bazel.lock b/pkgs/development/tools/build-managers/bazel/bazel_7/MODULE.bazel.lock
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/cpp-test-MODULE.bazel.lock b/pkgs/development/tools/build-managers/bazel/bazel_7/cpp-test-MODULE.bazel.lock
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/protobuf-test.MODULE.bazel.lock b/pkgs/development/tools/build-managers/bazel/bazel_7/protobuf-test.MODULE.bazel.lock

The whole patch: https://github.com/NixOS/nixpkgs/commit/0654331ff5b1018dd82f6a2c8ed2d5771793f5b6.patch
