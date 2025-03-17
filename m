From: "trollmii" <trollmii@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/36] isobiscuit: version 0.3.13
Date: Mon, 17 Mar 2025 13:58:21 +0000
Message-ID: <390678.patch.0d1290a97218@nixpkgs.nixlore.dev>
In-Reply-To: <390678@nixpkgs.nixlore.dev>
References: <390678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390678/commits/0d1290a9721804cc0402f57422a8be0ff65d7ac1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isobiscuit/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/is/isobiscuit/package.nix b/pkgs/by-name/is/isobiscuit/package.nix
index 4567e44ccd50..198f83569ccc 100644
--- a/pkgs/by-name/is/isobiscuit/package.nix
+++ b/pkgs/by-name/is/isobiscuit/package.nix
@@ -29,7 +29,7 @@ buildPythonPackage rec {
   ];
 
   meta = with lib; {
-    description = "IsoBiscuit is a tool for virtualization, where processes are running in biscuits.";
+    description = "IsoBiscuit is a tool for virtualization, where processes are running in biscuits. ";
     homepage = "https://github.com/isobiscuit/isobiscuit";
     license = licenses.asl20;
     maintainers = with maintainers; [ trollmii ];
