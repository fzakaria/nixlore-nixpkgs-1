From: "Sandeep Patel" <96694484+sandptel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] ilia: init at 3.1
Date: Fri, 07 Feb 2025 08:02:28 +0000
Message-ID: <380024.patch.e86827c89f44@nixpkgs.nixlore.dev>
In-Reply-To: <380024@nixpkgs.nixlore.dev>
References: <380024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380024/commits/e86827c89f448232f5dbaee8558423ac536b0ae4
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/by-name/il/ilia/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/il/ilia/package.nix b/pkgs/by-name/il/ilia/package.nix
index 99b1b7b19f22..787356b9abc4 100644
--- a/pkgs/by-name/il/ilia/package.nix
+++ b/pkgs/by-name/il/ilia/package.nix
@@ -58,7 +58,7 @@ stdenv.mkDerivation {
   '';
 
   meta = {
-    description = "A GTK-based Desktop Executor";
+    description = "GTK-based Desktop Executor";
     homepage = "https://github.com/regolith-linux/ilia";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ sandptel ];
