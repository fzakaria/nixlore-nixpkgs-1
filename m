From: "tropf" <tropf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] inkscape-extensions.inkstitch: add tropf as maintainer
Date: Thu, 19 Dec 2024 18:19:54 +0000
Message-ID: <366606.patch.40cd3e0ddca0@nixpkgs.nixlore.dev>
In-Reply-To: <366606@nixpkgs.nixlore.dev>
References: <366606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366606/commits/40cd3e0ddca0a58a9e2a2acbd3dc6049881e5750
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/inkscape/extensions/inkstitch/default.nix       | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/inkscape/extensions/inkstitch/default.nix b/pkgs/applications/graphics/inkscape/extensions/inkstitch/default.nix
index f3141c689d3b..c6e2b023480c 100644
--- a/pkgs/applications/graphics/inkscape/extensions/inkstitch/default.nix
+++ b/pkgs/applications/graphics/inkscape/extensions/inkstitch/default.nix
@@ -83,6 +83,9 @@ python3.pkgs.buildPythonApplication rec {
     description = "Inkscape extension for machine embroidery design";
     homepage = "https://inkstitch.org/";
     license = with lib.licenses; [ gpl3Plus ];
-    maintainers = with lib.maintainers; [ pluiedev ];
+    maintainers = with lib.maintainers; [
+      tropf
+      pluiedev
+    ];
   };
 }
