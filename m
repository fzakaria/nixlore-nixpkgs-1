From: "flurie" <flurie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] fix whitespace
Date: Thu, 29 Aug 2024 20:49:39 +0000
Message-ID: <338264.patch.46016bada373@nixpkgs.nixlore.dev>
In-Reply-To: <338264@nixpkgs.nixlore.dev>
References: <338264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338264/commits/46016bada3730c22055eb010818024ff46fd96e6
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/bazel/bazel_7/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
index bcdfc9397192..7772413cee04 100644
--- a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
@@ -230,7 +230,7 @@ let
 
         # bazel-external is auto-generated and should be removed
         # see https://bazel.build/external/vendor#vendor-symlinks for more details
-        rm vendor_dir/bazel-external 
+        rm vendor_dir/bazel-external
 
         runHook postBuild
       '';
