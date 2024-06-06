From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] polychromatic: fix typo that caused double wrapping
Date: Thu, 06 Jun 2024 00:06:54 +0000
Message-ID: <317594.patch.77dc9fc2e7b0@nixpkgs.nixlore.dev>
In-Reply-To: <317594@nixpkgs.nixlore.dev>
References: <317594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317594/commits/77dc9fc2e7b04d80202fa0a3a91a3853f4dc0f08
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/polychromatic/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/polychromatic/default.nix b/pkgs/applications/misc/polychromatic/default.nix
index 54c932526e70..326ce11b7cd5 100644
--- a/pkgs/applications/misc/polychromatic/default.nix
+++ b/pkgs/applications/misc/polychromatic/default.nix
@@ -71,7 +71,7 @@ python3Packages.buildPythonApplication rec {
     psmisc
   ];
 
-  dontWrapGapps = true;
+  dontWrapGApps = true;
   dontWrapQtApps = true;
 
   makeWrapperArgs = [
