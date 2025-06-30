From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libressl_4_1: init at 4.1.0
Date: Mon, 30 Jun 2025 13:22:52 +0000
Message-ID: <421245.patch.a087a5760b89@nixpkgs.nixlore.dev>
In-Reply-To: <421245@nixpkgs.nixlore.dev>
References: <421245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421245/commits/a087a5760b89244c19505541f5ca060e712634b8
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libressl/default.nix | 5 +++++
 pkgs/top-level/all-packages.nix                 | 1 +
 2 files changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/libressl/default.nix b/pkgs/development/libraries/libressl/default.nix
index 00bf49f5dc25..09b45a9d4461 100644
--- a/pkgs/development/libraries/libressl/default.nix
+++ b/pkgs/development/libraries/libressl/default.nix
@@ -190,4 +190,9 @@ in
       })
     ];
   };
+
+  libressl_4_1 = generic {
+    version = "4.1.0";
+    hash = "sha256-D3HBa9NL2qzNy5al2UpJIb+2EuxuDrp6gNiFTu/Yu2E=";
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 24df98de3f1c..2bd0c79503fd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9154,6 +9154,7 @@ with pkgs;
     libressl_3_8
     libressl_3_9
     libressl_4_0
+    libressl_4_1
     ;
 
   libressl = libressl_4_0;
