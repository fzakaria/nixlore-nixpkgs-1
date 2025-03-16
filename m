From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazel_{5,6,7}: add `meta.mainProgram`
Date: Sun, 16 Mar 2025 04:58:13 +0000
Message-ID: <390296.patch.f638e0b4c4f0@nixpkgs.nixlore.dev>
In-Reply-To: <390296@nixpkgs.nixlore.dev>
References: <390296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390296/commits/f638e0b4c4f0f9efe1f85575278fe55900901847
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/bazel/bazel_5/default.nix | 1 +
 pkgs/development/tools/build-managers/bazel/bazel_6/default.nix | 1 +
 pkgs/development/tools/build-managers/bazel/bazel_7/default.nix | 1 +
 3 files changed, 3 insertions(+)

diff --git a/pkgs/development/tools/build-managers/bazel/bazel_5/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_5/default.nix
index 6a4d5e6b9a59..882d7891a4f0 100644
--- a/pkgs/development/tools/build-managers/bazel/bazel_5/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/bazel_5/default.nix
@@ -184,6 +184,7 @@ stdenv.mkDerivation rec {
     ];
     license = licenses.asl20;
     maintainers = lib.teams.bazel.members;
+    mainProgram = "bazel";
     inherit platforms;
   };
 
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix
index a9ef3514a37f..a7704d6bbf5b 100644
--- a/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix
@@ -189,6 +189,7 @@ stdenv.mkDerivation rec {
     ];
     license = licenses.asl20;
     maintainers = lib.teams.bazel.members;
+    mainProgram = "bazel";
     inherit platforms;
   };
 
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
index 11da64513cbf..72e323f71bcf 100644
--- a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
@@ -528,6 +528,7 @@ stdenv.mkDerivation rec {
     ];
     license = licenses.asl20;
     maintainers = lib.teams.bazel.members;
+    mainProgram = "bazel";
     inherit platforms;
   };
 
