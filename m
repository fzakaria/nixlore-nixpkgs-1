From: "Ryan Yin" <xiaoyin_c@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/41] sad: add ryan4yin as a maintainer
Date: Sun, 22 Jun 2025 15:15:44 +0000
Message-ID: <419017.patch.65ce958b4a00@nixpkgs.nixlore.dev>
In-Reply-To: <419017@nixpkgs.nixlore.dev>
References: <419017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419017/commits/65ce958b4a00f3f1a10439c438212c9058419b2e
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d197b438f3421d2a74d9d87d0fe59d2b5cfa1550)
---
 pkgs/by-name/sa/sad/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sa/sad/package.nix b/pkgs/by-name/sa/sad/package.nix
index 07917e201eba..fb8c66094383 100644
--- a/pkgs/by-name/sa/sad/package.nix
+++ b/pkgs/by-name/sa/sad/package.nix
@@ -32,7 +32,10 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/ms-jpq/sad";
     changelog = "https://github.com/ms-jpq/sad/releases/tag/v${version}";
     license = licenses.mit;
-    maintainers = with maintainers; [ fab ];
+    maintainers = with maintainers; [
+      fab
+      ryan4yin
+    ];
     mainProgram = "sad";
   };
 }
