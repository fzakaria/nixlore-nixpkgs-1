From: "Carlos O'Ryan" <coryan@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Fix formatting
Date: Tue, 27 Feb 2024 01:48:38 +0000
Message-ID: <291716.patch.4f9e15030cc6@nixpkgs.nixlore.dev>
In-Reply-To: <291716@nixpkgs.nixlore.dev>
References: <291716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291716/commits/4f9e15030cc66294b94c9ddcd65c0a0cfe1ea660
X-GitHub-Login: coryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/google-cloud-cpp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/google-cloud-cpp/default.nix b/pkgs/development/libraries/google-cloud-cpp/default.nix
index 7aad649e6c5d..4d8ef6821240 100644
--- a/pkgs/development/libraries/google-cloud-cpp/default.nix
+++ b/pkgs/development/libraries/google-cloud-cpp/default.nix
@@ -112,7 +112,7 @@ stdenv.mkDerivation rec {
     runHook preInstallCheck
 
     # Disable any integration tests, which need to contact the internet.
-    # Also disable the `storage_benchmark_*` tests. 
+    # Also disable the `storage_benchmark_*` tests.
     # With Protobuf < 23.x they require -DGOOGLE_CLOUD_CPP_ENABLE_CTYPE_WORKAROUND=ON.
     # With Protobuf >= 23.x they require They require setting -DGOOGLE_CLOUD_CPP_ENABLE_CTYPE_WORKAROUND=OFF
     ctest --label-exclude integration-test --exclude-regex storage_benchmarks_
