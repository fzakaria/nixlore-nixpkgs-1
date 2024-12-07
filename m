From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lurk: add aarch64-linux support
Date: Sat, 07 Dec 2024 10:33:44 +0000
Message-ID: <362757.patch.7a01f8767a48@nixpkgs.nixlore.dev>
In-Reply-To: <362757@nixpkgs.nixlore.dev>
References: <362757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362757/commits/7a01f8767a4825abf342ef655637dbc50eab43b1
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lurk/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/lu/lurk/package.nix b/pkgs/by-name/lu/lurk/package.nix
index 78220ec4f5d9..daa459636fb5 100644
--- a/pkgs/by-name/lu/lurk/package.nix
+++ b/pkgs/by-name/lu/lurk/package.nix
@@ -34,6 +34,7 @@ rustPlatform.buildRustPackage rec {
     platforms = [
       "i686-linux"
       "x86_64-linux"
+      "aarch64-linux"
     ];
   };
 }
