From: "Carlos O'Ryan" <coryan@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Fix formatting
Date: Tue, 27 Feb 2024 01:48:36 +0000
Message-ID: <291716.patch.0378a82e8c5c@nixpkgs.nixlore.dev>
In-Reply-To: <291716@nixpkgs.nixlore.dev>
References: <291716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291716/commits/0378a82e8c5c23f07dab59ce7ccc385ddebc021d
X-GitHub-Login: coryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/google-cloud-cpp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/google-cloud-cpp/default.nix b/pkgs/development/libraries/google-cloud-cpp/default.nix
index 6e34a3427efc..d1464a92aef0 100644
--- a/pkgs/development/libraries/google-cloud-cpp/default.nix
+++ b/pkgs/development/libraries/google-cloud-cpp/default.nix
@@ -116,7 +116,7 @@ stdenv.mkDerivation rec {
     # require -DGOOGLE_CLOUD_CPP_ENABLE_CTYPE_WORKAROUND=ON. With
     # Protobuf  >= v23.x they require They require setting
     # -DGOOGLE_CLOUD_CPP_ENABLE_CTYPE_WORKAROUND=OFF
-    ctest --label-exclude integration-test --exclude-regex storage_benchmarks_ 
+    ctest --label-exclude integration-test --exclude-regex storage_benchmarks_
 
     runHook postInstallCheck
   '';
