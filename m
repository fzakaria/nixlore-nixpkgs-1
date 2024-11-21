From: "Ryan Cao" <70191398+ryanccn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ibm-plex: add @ryanccn as maintainer
Date: Thu, 21 Nov 2024 01:45:49 +0000
Message-ID: <357741.patch.99a571aea7f7@nixpkgs.nixlore.dev>
In-Reply-To: <357741@nixpkgs.nixlore.dev>
References: <357741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357741/commits/99a571aea7f70dbf835e58caf109af717f3080d4
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit da4a805906b506ae37643945a476ec1480770edb)
---
 pkgs/by-name/ib/ibm-plex/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ib/ibm-plex/package.nix b/pkgs/by-name/ib/ibm-plex/package.nix
index 95d0e89dbff4..734d5344c6d8 100644
--- a/pkgs/by-name/ib/ibm-plex/package.nix
+++ b/pkgs/by-name/ib/ibm-plex/package.nix
@@ -43,6 +43,9 @@ stdenvNoCC.mkDerivation {
     changelog = "https://github.com/IBM/plex/raw/v${version}/CHANGELOG.md";
     license = licenses.ofl;
     platforms = platforms.all;
-    maintainers = [ maintainers.romildo ];
+    maintainers = with maintainers; [
+      romildo
+      ryanccn
+    ];
   };
 }
