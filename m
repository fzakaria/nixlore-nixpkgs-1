From: "Yechiel" <41305372+yechielw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] updated to 2024.9.5
Date: Wed, 13 Nov 2024 10:31:00 +0000
Message-ID: <355638.patch.a9f1f4f651d8@nixpkgs.nixlore.dev>
In-Reply-To: <355638@nixpkgs.nixlore.dev>
References: <355638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355638/commits/a9f1f4f651d81b49bc227f66670cc388df7aaaec
X-GitHub-Login: yechielw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/burpsuite/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bu/burpsuite/package.nix b/pkgs/by-name/bu/burpsuite/package.nix
index 0f2930f8fabf..5253d2495b66 100644
--- a/pkgs/by-name/bu/burpsuite/package.nix
+++ b/pkgs/by-name/bu/burpsuite/package.nix
@@ -9,20 +9,20 @@
 }:
 
 let
-  version = "2024.8.5";
+  version = "2024.9.5";
 
   product =
     if proEdition then
       {
         productName = "pro";
         productDesktop = "Burp Suite Professional Edition";
-        hash = "sha256-bG1+U16qRNnHHhjloUIMxBH7/zKRo0b3tEX1ebsClL4=";
+        hash = "sha256-pTuz2yOm4mqt2S74MxgCx1W+mIu1Ykv6hTS1crSjt2I=";
       }
     else
       {
         productName = "community";
         productDesktop = "Burp Suite Community Edition";
-        hash = "sha256-rUDG2L/MC6vX58If7rLHKd73hyV2lSdO1ZZu9tDaznM=";
+        hash = "sha256-eMAMj9v/T1SaZbkVmkrEiWNF44jug9FpTK4Mru7jKvA=";
       };
 
   src = fetchurl {
