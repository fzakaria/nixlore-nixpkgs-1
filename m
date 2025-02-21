From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eigenmath: 337-unstable-2025-01-31 -> 337-unstable-2025-02-18
Date: Fri, 21 Feb 2025 14:15:12 +0000
Message-ID: <383952.patch.6223d154059e@nixpkgs.nixlore.dev>
In-Reply-To: <383952@nixpkgs.nixlore.dev>
References: <383952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383952/commits/6223d154059ecd69a73ba8e4e39e7afc7341500d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ei/eigenmath/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ei/eigenmath/package.nix b/pkgs/by-name/ei/eigenmath/package.nix
index 8a42bc5e7e9b..c552b3b92811 100644
--- a/pkgs/by-name/ei/eigenmath/package.nix
+++ b/pkgs/by-name/ei/eigenmath/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "eigenmath";
-  version = "337-unstable-2025-01-31";
+  version = "337-unstable-2025-02-18";
 
   src = fetchFromGitHub {
     owner = "georgeweigt";
     repo = pname;
-    rev = "42a92c35d0ccc85fd8b16aa432c641edd3fa5b87";
-    hash = "sha256-59iD5ivu2hPBfoxItfmTek4944ch6PlkAiVIimmvI5o=";
+    rev = "0c1d7cbb618c62e3a691e3cd4991bbf472faeb66";
+    hash = "sha256-lyHWt5EWO96b+E1GpcVTgAuXpGAzvy6qTn1boKEHUVU=";
   };
 
   checkPhase =
