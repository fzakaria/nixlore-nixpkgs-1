From: "Guillaume Maudoux" <guillaume.maudoux@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/40] bazel_7: rename protobuf test lockfile, part 2
Date: Tue, 02 Jan 2024 08:20:11 +0000
Message-ID: <278226.patch.e991b2b54a4b@nixpkgs.nixlore.dev>
In-Reply-To: <278226@nixpkgs.nixlore.dev>
References: <278226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278226/commits/e991b2b54a4b09224816bc1dc2f3237ece892aab
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7dd831bac7bf341efcd7914851ba8f0189e42d25)
---
 .../tools/build-managers/bazel/bazel_7/protobuf-test.nix        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/protobuf-test.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/protobuf-test.nix
index 0a781c9dca72..37520ad3008a 100644
--- a/pkgs/development/tools/build-managers/bazel/bazel_7/protobuf-test.nix
+++ b/pkgs/development/tools/build-managers/bazel/bazel_7/protobuf-test.nix
@@ -108,7 +108,7 @@ let
   workspaceDir = runLocal "our_workspace" { } (''
     mkdir $out
     cp ${MODULE} $out/MODULE.bazel
-    cp ${./tests.MODULE.bazel.lock} $out/MODULE.bazel.lock
+    cp ${./protobuf-test.MODULE.bazel.lock} $out/MODULE.bazel.lock
     #cp ${WORKSPACE} $out/WORKSPACE
     touch $out/WORKSPACE
     touch $out/BUILD.bazel
