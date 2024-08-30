From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.konsole: add mainProgram
Date: Fri, 30 Aug 2024 08:21:43 +0000
Message-ID: <338354.patch.914f69f0a552@nixpkgs.nixlore.dev>
In-Reply-To: <338354@nixpkgs.nixlore.dev>
References: <338354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338354/commits/914f69f0a5520c4c743ac048547f41c711131d8e
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/konsole/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/kde/gear/konsole/default.nix b/pkgs/kde/gear/konsole/default.nix
index 8cd29b8a4f91..65a94bb19096 100644
--- a/pkgs/kde/gear/konsole/default.nix
+++ b/pkgs/kde/gear/konsole/default.nix
@@ -7,4 +7,6 @@ mkKdeDerivation {
   pname = "konsole";
 
   extraBuildInputs = [qt5compat qtmultimedia];
+
+  meta.mainProgram = "konsole";
 }
