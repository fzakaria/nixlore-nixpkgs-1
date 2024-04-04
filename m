From: "Jeshua Lin" <jeslinmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cozette: add .psf
Date: Thu, 04 Apr 2024 05:13:10 +0000
Message-ID: <301440.patch.1fddd029c8b8@nixpkgs.nixlore.dev>
In-Reply-To: <301440@nixpkgs.nixlore.dev>
References: <301440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301440/commits/1fddd029c8b8c5ffc3bc656db1b1ce6164b8a7a6
X-GitHub-Login: jeslinmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/cozette/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/data/fonts/cozette/default.nix b/pkgs/data/fonts/cozette/default.nix
index de8e64c843ca..b21146a6a45b 100644
--- a/pkgs/data/fonts/cozette/default.nix
+++ b/pkgs/data/fonts/cozette/default.nix
@@ -16,6 +16,7 @@ stdenvNoCC.mkDerivation rec {
     install -Dm644 *.otf -t $out/share/fonts/opentype
     install -Dm644 *.bdf -t $out/share/fonts/misc
     install -Dm644 *.otb -t $out/share/fonts/misc
+    install -Dm644 *.psf -t $out/share/fonts/misc
     install -Dm644 *.woff -t $out/share/fonts/woff
     install -Dm644 *.woff2 -t $out/share/fonts/woff2
 
