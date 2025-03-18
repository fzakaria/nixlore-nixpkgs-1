From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chirp: 0.4.0-unstable-2025-03-07 -> 0.4.0-unstable-2025-03-17
Date: Tue, 18 Mar 2025 09:16:21 +0000
Message-ID: <390898.patch.1755466364e9@nixpkgs.nixlore.dev>
In-Reply-To: <390898@nixpkgs.nixlore.dev>
References: <390898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390898/commits/1755466364e97b0882c3e2e0d8ffb0e8251775d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chirp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chirp/package.nix b/pkgs/by-name/ch/chirp/package.nix
index ca0d27a1adaa..4d5d22703cf4 100644
--- a/pkgs/by-name/ch/chirp/package.nix
+++ b/pkgs/by-name/ch/chirp/package.nix
@@ -11,14 +11,14 @@
 
 python3Packages.buildPythonApplication {
   pname = "chirp";
-  version = "0.4.0-unstable-2025-03-07";
+  version = "0.4.0-unstable-2025-03-17";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kk7ds";
     repo = "chirp";
-    rev = "7ba82c4faca496cf1370554a3485c1573b6a38a0";
-    hash = "sha256-UhQF6yfykraz5DblyW8cSP/XY+j/uxJtUVDpgdWlHZU=";
+    rev = "7d0a609a24efa7861a9cedd0abe057a250857d97";
+    hash = "sha256-BL5+z3CFInCEXgwyx4sHaHbUXLWwe/JWevD1ZDxQStQ=";
   };
 
   nativeBuildInputs = [
