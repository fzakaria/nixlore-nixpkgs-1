From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eigenmath: 337-unstable-2025-02-18 -> 337-unstable-2025-03-05
Date: Thu, 06 Mar 2025 18:16:54 +0000
Message-ID: <387674.patch.b85a0ea70c7f@nixpkgs.nixlore.dev>
In-Reply-To: <387674@nixpkgs.nixlore.dev>
References: <387674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387674/commits/b85a0ea70c7fb59b140c2b75aabf72ae91ab89f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ei/eigenmath/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ei/eigenmath/package.nix b/pkgs/by-name/ei/eigenmath/package.nix
index c552b3b92811..fc305e20d39c 100644
--- a/pkgs/by-name/ei/eigenmath/package.nix
+++ b/pkgs/by-name/ei/eigenmath/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "eigenmath";
-  version = "337-unstable-2025-02-18";
+  version = "337-unstable-2025-03-05";
 
   src = fetchFromGitHub {
     owner = "georgeweigt";
     repo = pname;
-    rev = "0c1d7cbb618c62e3a691e3cd4991bbf472faeb66";
-    hash = "sha256-lyHWt5EWO96b+E1GpcVTgAuXpGAzvy6qTn1boKEHUVU=";
+    rev = "8fc8573000f40a8322f7fc140f384cf79e8c4a7f";
+    hash = "sha256-MQnQmxafJhwxVJ+iAwAm48nFCE9QVel56xWgX8egmOk=";
   };
 
   checkPhase =
