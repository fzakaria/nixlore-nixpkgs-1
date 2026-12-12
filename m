From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tango-database: 5.31 -> 5.32
Date: Sat, 12 Dec 2026 11:44:40 +0000
Message-ID: <601277.patch.f083f29a9cbc@nixpkgs.nixlore.dev>
In-Reply-To: <601277@nixpkgs.nixlore.dev>
References: <601277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601277/commits/f083f29a9cbc0c2e02233fbd5bab5960bef30722
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tango-database/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tango-database/package.nix b/pkgs/by-name/ta/tango-database/package.nix
index 670eae78b176..ab5b6286555c 100644
--- a/pkgs/by-name/ta/tango-database/package.nix
+++ b/pkgs/by-name/ta/tango-database/package.nix
@@ -17,14 +17,14 @@
 # See $out/share/tango/db/create_db.sh
 stdenv.mkDerivation (finalAttrs: {
   pname = "tango-database";
-  version = "5.31";
+  version = "5.32";
 
   src = fetchFromGitLab {
     owner = "tango-controls";
     repo = "TangoDatabase";
     tag = "Database-Release-${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-nuIYP12i5etbkxR/Uf28rM1/RlnFVtWUyovCTfDk03Q=";
+    hash = "sha256-rAI0di97H82H8nRMQYjS1MntPsiB8EhZeta3SJgacUQ=";
   };
 
   nativeBuildInputs = [
