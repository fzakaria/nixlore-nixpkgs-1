From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] taisei: add Gliczy as maintainer
Date: Mon, 04 Nov 2024 19:35:49 +0000
Message-ID: <353696.patch.fb3821722e9c@nixpkgs.nixlore.dev>
In-Reply-To: <353696@nixpkgs.nixlore.dev>
References: <353696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353696/commits/fb3821722e9cb3311cdcff40e6d89595c7e9c90b
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taisei/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/taisei/package.nix b/pkgs/by-name/ta/taisei/package.nix
index 0a48f6e4db8f..e49ddb851ed7 100644
--- a/pkgs/by-name/ta/taisei/package.nix
+++ b/pkgs/by-name/ta/taisei/package.nix
@@ -69,7 +69,10 @@ stdenv.mkDerivation rec {
       mit
       cc-by-40
     ];
-    maintainers = with lib.maintainers; [ lambda-11235 ];
+    maintainers = with lib.maintainers; [
+      lambda-11235
+      Gliczy
+    ];
     platforms = lib.platforms.all;
   };
 }
