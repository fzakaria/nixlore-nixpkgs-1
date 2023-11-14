From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] plantuml: add `meta.mainProgram` attribute
Date: Tue, 14 Nov 2023 17:58:31 +0000
Message-ID: <267498.patch.a33ae98e815d@nixpkgs.nixlore.dev>
In-Reply-To: <267498@nixpkgs.nixlore.dev>
References: <267498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267498/commits/a33ae98e815d98c114f8b90105425179ca5982ae
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/plantuml/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/plantuml/default.nix b/pkgs/tools/misc/plantuml/default.nix
index eb6cfb7ebcbe..420376184b57 100644
--- a/pkgs/tools/misc/plantuml/default.nix
+++ b/pkgs/tools/misc/plantuml/default.nix
@@ -29,6 +29,7 @@ stdenv.mkDerivation rec {
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     # "plantuml -license" says GPLv3 or later
     license = licenses.gpl3Plus;
+    mainProgram = "plantuml";
     maintainers = with maintainers; [ bjornfor Mogria ];
     platforms = platforms.unix;
   };
