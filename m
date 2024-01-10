From: "Kiara Grouwstra" <kiara@bij1.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bibata-cursors: 2.0.5 -> 2.0.5
Date: Wed, 10 Jan 2024 13:21:29 +0000
Message-ID: <280034.patch.a81cd7f9d203@nixpkgs.nixlore.dev>
In-Reply-To: <280034@nixpkgs.nixlore.dev>
References: <280034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280034/commits/a81cd7f9d2030077ed9b99b86285253d273bc073
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/bibata-cursors/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/icons/bibata-cursors/default.nix b/pkgs/data/icons/bibata-cursors/default.nix
index 06c8becd64e5..edd79b6a57b6 100644
--- a/pkgs/data/icons/bibata-cursors/default.nix
+++ b/pkgs/data/icons/bibata-cursors/default.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "bibata-cursors";
-  version = "2.0.3";
+  version = "2.0.5";
 
   src = fetchFromGitHub {
     owner = "ful1e5";
     repo = "Bibata_Cursor";
     rev = "v${version}";
-    sha256 = "zCk7qgPeae0BfzhxxU2Dk1SOWJQOxiWyJuzH/ri+Gq4=";
+    sha256 = "sha256-BjLvQ6cjvN0jVEBvKyP6HeFDYH9tdUSP+lgREPX9JIw=";
   };
 
   buildInputs = [ clickgen attrs ];
