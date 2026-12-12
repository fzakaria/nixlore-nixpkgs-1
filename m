From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fireworks-ai: 1.2.40 -> 1.2.44
Date: Sat, 12 Dec 2026 11:18:56 +0000
Message-ID: <601256.patch.01b3cc567d19@nixpkgs.nixlore.dev>
In-Reply-To: <601256@nixpkgs.nixlore.dev>
References: <601256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601256/commits/01b3cc567d1921c29c392e90a406b206c4161115
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fireworks-ai/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fireworks-ai/default.nix b/pkgs/development/python-modules/fireworks-ai/default.nix
index 4138e2862d1e..7d82c4d241fe 100644
--- a/pkgs/development/python-modules/fireworks-ai/default.nix
+++ b/pkgs/development/python-modules/fireworks-ai/default.nix
@@ -37,14 +37,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fireworks-ai";
-  version = "1.2.40";
+  version = "1.2.44";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fw-ai-external";
     repo = "python-sdk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wuO8TuKmohJ+esmp1VxaCaL/6S3Nj+X6Y5wL3GkyJAo=";
+    hash = "sha256-4jsArtUnpzfWo9ksvOlOc6LIY+oUPvSIpshbsbTthyk=";
   };
 
   postPatch = ''
