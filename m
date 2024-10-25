From: "cryptoluks" <9020527+cryptoluks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] burpsuite: 2024.8.5 -> 2024.9.3
Date: Fri, 25 Oct 2024 08:39:25 +0000
Message-ID: <351118.patch.752a11d779be@nixpkgs.nixlore.dev>
In-Reply-To: <351118@nixpkgs.nixlore.dev>
References: <351118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351118/commits/752a11d779be9594ce24bd73595ac7613f17fc1f
X-GitHub-Login: cryptoluks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/burpsuite/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/burpsuite/default.nix b/pkgs/tools/networking/burpsuite/default.nix
index 45205721c4c8..1d51b2f7582c 100644
--- a/pkgs/tools/networking/burpsuite/default.nix
+++ b/pkgs/tools/networking/burpsuite/default.nix
@@ -9,20 +9,20 @@
 }:
 
 let
-  version = "2024.8.5";
+  version = "2024.9.3";
 
   product =
     if proEdition then
       {
         productName = "pro";
         productDesktop = "Burp Suite Professional Edition";
-        hash = "sha256-bG1+U16qRNnHHhjloUIMxBH7/zKRo0b3tEX1ebsClL4=";
+        hash = "sha256-5bIEHby+2wi1LtT/qVxUZqtEqovFfnSzo+79VAG151I=";
       }
     else
       {
         productName = "community";
         productDesktop = "Burp Suite Community Edition";
-        hash = "sha256-rUDG2L/MC6vX58If7rLHKd73hyV2lSdO1ZZu9tDaznM=";
+        hash = "sha256-9XQsNz3Kh3FtSt9GcN8a3s+4iw0eP+A2AawFDjIAuhI=";
       };
 
   src = fetchurl {
