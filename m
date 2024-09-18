From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] contour: 0.4.3.6442 -> 0.5.1.7247
Date: Wed, 18 Sep 2024 12:47:19 +0000
Message-ID: <342791.patch.e85006e5b813@nixpkgs.nixlore.dev>
In-Reply-To: <342791@nixpkgs.nixlore.dev>
References: <342791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342791/commits/e85006e5b813f62cf4bcbeee063153f508a90b6e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/terminal-emulators/contour/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/terminal-emulators/contour/default.nix b/pkgs/applications/terminal-emulators/contour/default.nix
index 78a1b7243cdc..5e890bdc75df 100644
--- a/pkgs/applications/terminal-emulators/contour/default.nix
+++ b/pkgs/applications/terminal-emulators/contour/default.nix
@@ -29,13 +29,13 @@
 
 stdenv.mkDerivation (final: {
   pname = "contour";
-  version = "0.4.3.6442";
+  version = "0.5.1.7247";
 
   src = fetchFromGitHub {
     owner = "contour-terminal";
     repo = "contour";
     rev = "v${final.version}";
-    hash = "sha256-m3BEhGbyQm07+1/h2IRhooLPDewmSuhRHOMpWPDluiY=";
+    hash = "sha256-/vpbyaULemyM3elwaoofvbeeID7jNrmu8X8HlZxWGCk=";
   };
 
   patches = [ ./dont-fix-app-bundle.diff ];
