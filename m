From: "Antoine Sauzeau" <antoine.sauzeau3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dward2json: add myself as maintainer
Date: Mon, 16 Jun 2025 18:33:20 +0000
Message-ID: <417297.patch.2f4a719c68ab@nixpkgs.nixlore.dev>
In-Reply-To: <417297@nixpkgs.nixlore.dev>
References: <417297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417297/commits/2f4a719c68ab8c3063779ec517eddf485f67db9d
X-GitHub-Login: asauzeau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Antoine Sauzeau <antoine.sauzeau3@gmail.com>
---
 pkgs/by-name/dw/dwarf2json/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dw/dwarf2json/package.nix b/pkgs/by-name/dw/dwarf2json/package.nix
index 8c6fef5fe753..7b910440c0ce 100644
--- a/pkgs/by-name/dw/dwarf2json/package.nix
+++ b/pkgs/by-name/dw/dwarf2json/package.nix
@@ -26,7 +26,10 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/volatilityfoundation/dwarf2json";
     description = "Convert ELF/DWARF symbol and type information into vol3's intermediate JSON";
     license = licenses.vol-sl;
-    maintainers = with maintainers; [ arkivm ];
+    maintainers = with maintainers; [
+      arkivm
+      asauzeau
+    ];
     mainProgram = "dwarf2json";
   };
 })
