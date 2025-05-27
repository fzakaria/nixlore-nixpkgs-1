From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solanum: 0-unstable-2025-05-11 -> 0-unstable-2025-05-21
Date: Tue, 27 May 2025 10:19:55 +0000
Message-ID: <411356.patch.db30a8568994@nixpkgs.nixlore.dev>
In-Reply-To: <411356@nixpkgs.nixlore.dev>
References: <411356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411356/commits/db30a8568994be3a9ba52947ede301756150281b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/irc/solanum/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/irc/solanum/default.nix b/pkgs/servers/irc/solanum/default.nix
index 5d217aec733b..f53ac47ecc04 100644
--- a/pkgs/servers/irc/solanum/default.nix
+++ b/pkgs/servers/irc/solanum/default.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation {
   pname = "solanum";
-  version = "0-unstable-2025-05-11";
+  version = "0-unstable-2025-05-21";
 
   src = fetchFromGitHub {
     owner = "solanum-ircd";
     repo = "solanum";
-    rev = "b3d3796e690ce2482c1365d99e3329d5587b75d5";
-    hash = "sha256-hRiBcX2KDAdtx4G3jJyQlLvhfUutHoy85Upni1RfOHY=";
+    rev = "6ac284622813f4f64fa8e0bf905c4b35d244b343";
+    hash = "sha256-rUdxAjH1cvfCYQmt3DKWbxL4bctjhSn4pMl1TzLdL6g=";
   };
 
   patches = [
