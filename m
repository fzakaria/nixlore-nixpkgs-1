From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] abseil-cpp: 20240722.1 -> 20250121.1
Date: Sun, 06 Apr 2025 19:06:27 +0000
Message-ID: <396628.patch.fed41e532fad@nixpkgs.nixlore.dev>
In-Reply-To: <396628@nixpkgs.nixlore.dev>
References: <396628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396628/commits/fed41e532fad2bc2ed71dda5f6f7c2cccab47c03
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/abseil/abseil-cpp/compare/20240722.1...20250127.1

Changelog: https://github.com/abseil/abseil-cpp/releases/tag/20250127.1
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ee09bc56187f..4e1655d4fde1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8978,7 +8978,7 @@ with pkgs;
       else
         stdenv;
   };
-  abseil-cpp = abseil-cpp_202407;
+  abseil-cpp = abseil-cpp_202501;
 
   acl = callPackage ../development/libraries/acl { };
 
