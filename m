From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] plantuml-server: add anthonyroussel to maintainers
Date: Sun, 22 Sep 2024 14:47:09 +0000
Message-ID: <343735.patch.cb8c920de805@nixpkgs.nixlore.dev>
In-Reply-To: <343735@nixpkgs.nixlore.dev>
References: <343735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343735/commits/cb8c920de80585e5df8db5b317ac65f495672260
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plantuml-server/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pl/plantuml-server/package.nix b/pkgs/by-name/pl/plantuml-server/package.nix
index a8125475df88..189da083d1ef 100644
--- a/pkgs/by-name/pl/plantuml-server/package.nix
+++ b/pkgs/by-name/pl/plantuml-server/package.nix
@@ -31,6 +31,9 @@ stdenv.mkDerivation rec {
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = licenses.gpl3Plus;
     platforms = platforms.all;
-    maintainers = with maintainers; [ truh ];
+    maintainers = with maintainers; [
+      truh
+      anthonyroussel
+    ];
   };
 }
