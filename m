From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] urn-timer: 0-unstable-2025-02-07 -> 0-unstable-2025-04-17
Date: Thu, 17 Apr 2025 16:50:30 +0000
Message-ID: <399517.patch.af58e86d62cb@nixpkgs.nixlore.dev>
In-Reply-To: <399517@nixpkgs.nixlore.dev>
References: <399517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399517/commits/af58e86d62cb63c69b1983d778c1aeeb8fef362c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/urn-timer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ur/urn-timer/package.nix b/pkgs/by-name/ur/urn-timer/package.nix
index 53f4526ce2e7..8222cac03c2b 100644
--- a/pkgs/by-name/ur/urn-timer/package.nix
+++ b/pkgs/by-name/ur/urn-timer/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation {
   pname = "urn-timer";
-  version = "0-unstable-2025-02-07";
+  version = "0-unstable-2025-04-17";
 
   src = fetchFromGitHub {
     owner = "paoloose";
     repo = "urn";
-    rev = "0486ff9af0a404e73d66ea3d8ad7f9107efff35f";
-    hash = "sha256-3fgKs0cWr972pYLTfIy6HLDP+GUdNog4FEQ70ACKYKI=";
+    rev = "5eea3f9efb03758bfafcd029406797d34e4c875b";
+    hash = "sha256-rlUFZiA2fMa5QkKqKBRkiM8o2nioD0MPn6eJTJSJq3M=";
   };
 
   nativeBuildInputs = [
