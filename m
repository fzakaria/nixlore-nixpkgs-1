From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] terminator: drop useless pytest-runner
Date: Sun, 21 Jul 2024 14:20:20 +0000
Message-ID: <328922.patch.cbd46bcbc289@nixpkgs.nixlore.dev>
In-Reply-To: <328922@nixpkgs.nixlore.dev>
References: <328922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328922/commits/cbd46bcbc2896dfe15d86ae058c3cc37b4cfdaf3
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/terminal-emulators/terminator/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/terminal-emulators/terminator/default.nix b/pkgs/applications/terminal-emulators/terminator/default.nix
index aedbb761a8ca..01047f26bc63 100644
--- a/pkgs/applications/terminal-emulators/terminator/default.nix
+++ b/pkgs/applications/terminal-emulators/terminator/default.nix
@@ -30,7 +30,6 @@ python3.pkgs.buildPythonApplication rec {
     gobject-introspection
     makeBinaryWrapper
     wrapGAppsHook3
-    python3.pkgs.pytest-runner
   ];
 
   buildInputs = [
