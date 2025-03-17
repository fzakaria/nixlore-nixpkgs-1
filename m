From: "TrollMii" <140972023+TrollMii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/36] Update pkgs/by-name/is/isobiscuit/package.nix
Date: Mon, 17 Mar 2025 13:58:23 +0000
Message-ID: <390678.patch.fba0524d0d56@nixpkgs.nixlore.dev>
In-Reply-To: <390678@nixpkgs.nixlore.dev>
References: <390678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390678/commits/fba0524d0d565037bf32e3745f0fa51232f19623
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/by-name/is/isobiscuit/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/is/isobiscuit/package.nix b/pkgs/by-name/is/isobiscuit/package.nix
index 5e8ab4fb8851..570547d5c7d2 100644
--- a/pkgs/by-name/is/isobiscuit/package.nix
+++ b/pkgs/by-name/is/isobiscuit/package.nix
@@ -28,10 +28,10 @@ buildPythonPackage rec {
     colorama
   ];
 
-  meta = with lib; {
-    description = "IsoBiscuit is a tool for virtualization, where processes are running in biscuits. ";
+  meta = {
+    description = "Tool for virtualizing isolated processes";
     homepage = "https://github.com/isobiscuit/isobiscuit";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ trollmii ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ trollmii ];
   };
 }
