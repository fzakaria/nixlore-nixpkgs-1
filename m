From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] easyeffects: adopt
Date: Wed, 26 Jun 2024 01:16:31 +0000
Message-ID: <322534.patch.f54b19ef88bf@nixpkgs.nixlore.dev>
In-Reply-To: <322534@nixpkgs.nixlore.dev>
References: <322534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322534/commits/f54b19ef88bf50bd26aa5dabc431db9331b2aa56
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/easyeffects/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ea/easyeffects/package.nix b/pkgs/by-name/ea/easyeffects/package.nix
index 84420ff058ab..7f97c4a6a63d 100644
--- a/pkgs/by-name/ea/easyeffects/package.nix
+++ b/pkgs/by-name/ea/easyeffects/package.nix
@@ -120,7 +120,7 @@ stdenv.mkDerivation rec {
     description = "Audio effects for PipeWire applications";
     homepage = "https://github.com/wwmm/easyeffects";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ getchoo ];
     platforms = platforms.linux;
     mainProgram = "easyeffects";
   };
