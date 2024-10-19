From: "Dennis Wuitz" <dennish@wuitz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.parselmouth: 0.4.4 -> 0.4.5
Date: Sat, 19 Oct 2024 18:48:58 +0000
Message-ID: <349840.patch.209bada01b29@nixpkgs.nixlore.dev>
In-Reply-To: <349840@nixpkgs.nixlore.dev>
References: <349840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349840/commits/209bada01b29c2a7fef06c645807dd488ad5719e
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/parselmouth/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/parselmouth/default.nix b/pkgs/development/python-modules/parselmouth/default.nix
index 43e718c133ae..78417fe48c0b 100644
--- a/pkgs/development/python-modules/parselmouth/default.nix
+++ b/pkgs/development/python-modules/parselmouth/default.nix
@@ -14,17 +14,16 @@
 
 buildPythonPackage rec {
   pname = "parselmouth";
-  version = "0.4.4";
+  version = "0.4.5";
   pyproject = true;
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "YannickJadoul";
     repo = "Parselmouth";
-    # Stable branch with cherry picked changes to fit to the newer dependencies versions https://github.com/YannickJadoul/Parselmouth/issues/130
-    rev = "c2cbecc0ce4a0b5d3052cc6c6fbddf4bf133655d";
+    rev = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-+6id0PVfpiVjee7O4ZoskNK0dz5ZmTYRTtum3B3tIgE=";
+    hash = "sha256-/Hde/DpSbmHs8WF3PAk4esYuMgOX6SxMaYJrrHYr/ZU=";
   };
 
   configurePhase = ''
