From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] plantuml-c4: add anthonyroussel to maintainers
Date: Sun, 22 Sep 2024 14:47:03 +0000
Message-ID: <343735.patch.00b7f08db762@nixpkgs.nixlore.dev>
In-Reply-To: <343735@nixpkgs.nixlore.dev>
References: <343735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343735/commits/00b7f08db7626eafeed196804a137a70662b5208
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plantuml-c4/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pl/plantuml-c4/package.nix b/pkgs/by-name/pl/plantuml-c4/package.nix
index b1028c2d7dab..a17aedefee26 100644
--- a/pkgs/by-name/pl/plantuml-c4/package.nix
+++ b/pkgs/by-name/pl/plantuml-c4/package.nix
@@ -80,7 +80,10 @@ stdenv.mkDerivation {
     mainProgram = "plantuml";
     homepage = "https://github.com/plantuml-stdlib/C4-PlantUML";
     license = licenses.mit;
-    maintainers = with maintainers; [ tfc ];
+    maintainers = with maintainers; [
+      tfc
+      anthonyroussel
+    ];
     platforms = platforms.unix;
   };
 }
