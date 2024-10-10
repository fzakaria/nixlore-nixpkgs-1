From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jetbrains-toolbox: 2.4.1.32573 -> 2.5.1.34629
Date: Thu, 10 Oct 2024 09:54:55 +0000
Message-ID: <347704.patch.a614e9006e01@nixpkgs.nixlore.dev>
In-Reply-To: <347704@nixpkgs.nixlore.dev>
References: <347704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347704/commits/a614e9006e01c0c05769eb1062d39ab9ae6101e0
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jetbrains-toolbox/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/je/jetbrains-toolbox/package.nix b/pkgs/by-name/je/jetbrains-toolbox/package.nix
index 71d8fc98c0e2..2a66577c476b 100644
--- a/pkgs/by-name/je/jetbrains-toolbox/package.nix
+++ b/pkgs/by-name/je/jetbrains-toolbox/package.nix
@@ -11,11 +11,11 @@
 }:
 let
   pname = "jetbrains-toolbox";
-  version = "2.4.1.32573";
+  version = "2.5.1.34629";
 
   src = fetchzip {
     url = "https://download.jetbrains.com/toolbox/jetbrains-toolbox-${version}.tar.gz";
-    hash = "sha256-6sfO9tDIdp/xuNtqZ7UXqzP1SuLd6ZAF7lMTlaF3Z80=";
+    hash = "sha256-YaMlvgktoa738grHarJX2Uh5PZ7qHuASyJBcUhMssEI=";
     stripRoot = false;
   };
 
