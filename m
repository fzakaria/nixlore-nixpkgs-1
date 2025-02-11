From: =?utf-8?q?Alexander_Aleksandrovi=C4=8D_Klimov?= <alexander.klimov@icinga.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icingaweb2: correct license GPLv2 -> GPLv2+
Date: Tue, 11 Feb 2025 12:30:35 +0000
Message-ID: <381145.patch.9a9dcd53972d@nixpkgs.nixlore.dev>
In-Reply-To: <381145@nixpkgs.nixlore.dev>
References: <381145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381145/commits/9a9dcd53972d835561475415d2faf6cc7b1e2c50
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/icingaweb2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/icingaweb2/default.nix b/pkgs/servers/icingaweb2/default.nix
index 20ad08cde1a0..8a948d00c94c 100644
--- a/pkgs/servers/icingaweb2/default.nix
+++ b/pkgs/servers/icingaweb2/default.nix
@@ -37,7 +37,7 @@ stdenvNoCC.mkDerivation rec {
       Analyse problems and act on them.
     '';
     homepage = "https://www.icinga.com/products/icinga-web-2/";
-    license = licenses.gpl2Only;
+    license = licenses.gpl2Plus;
     maintainers = teams.helsinki-systems.members;
     mainProgram = "icingacli";
     platforms = platforms.all;
