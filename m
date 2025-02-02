From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyberpunk-neon: 0-unstable-2024-11-07 -> 0-unstable-2025-02-01
Date: Sun, 02 Feb 2025 10:25:41 +0000
Message-ID: <378778.patch.682a3b16575e@nixpkgs.nixlore.dev>
In-Reply-To: <378778@nixpkgs.nixlore.dev>
References: <378778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378778/commits/682a3b16575ea1d6d9d2dd20543afc41eab5a2d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cyberpunk-neon/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cy/cyberpunk-neon/package.nix b/pkgs/by-name/cy/cyberpunk-neon/package.nix
index 61068405a14a..bb1079c1bb76 100644
--- a/pkgs/by-name/cy/cyberpunk-neon/package.nix
+++ b/pkgs/by-name/cy/cyberpunk-neon/package.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "cyberpunk-neon";
-  version = "0-unstable-2024-11-07";
+  version = "0-unstable-2025-02-01";
 
   src = fetchFromGitHub {
     owner = "Roboron3042";
     repo = "Cyberpunk-Neon";
-    rev = "f036cc70f39caa91b8ff1dab16194a97848ee378";
-    hash = "sha256-PmCzTj9TfFzilO+Sf976hhcBwUq7qyG1+HbwwBD777o=";
+    rev = "eb7595459c0d4164262e0ccaf8d6e5c1936a6f67";
+    hash = "sha256-whHBIxEGGvTPVUaE/HQDb/Qyl5sPMGlOmofgNCBaNng=";
   };
 
   outputs = [
