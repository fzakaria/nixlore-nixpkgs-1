From: "Robert Medeiros" <robert@crimeminister.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] riemann: add maintainer
Date: Sat, 25 Jan 2025 00:46:58 +0000
Message-ID: <376553.patch.ea60bae1016f@nixpkgs.nixlore.dev>
In-Reply-To: <376553@nixpkgs.nixlore.dev>
References: <376553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376553/commits/ea60bae1016f1aca16e2ce298e0e5bff4a53b99c
X-GitHub-Login: crimeminister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/riemann/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ri/riemann/package.nix b/pkgs/by-name/ri/riemann/package.nix
index 915f8319dd0f..fc3b0d07ff3c 100644
--- a/pkgs/by-name/ri/riemann/package.nix
+++ b/pkgs/by-name/ri/riemann/package.nix
@@ -35,6 +35,6 @@ stdenv.mkDerivation rec {
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = licenses.epl10;
     platforms = platforms.all;
-    maintainers = [ ];
+    maintainers = with maintainers; [ crimeminister ];
   };
 }
