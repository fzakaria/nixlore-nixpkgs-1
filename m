From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fmtoy: 0-unstable-2024-06-11 -> 0-unstable-2024-11-13
Date: Tue, 10 Dec 2024 06:16:37 +0000
Message-ID: <363833.patch.a7aedc9802c0@nixpkgs.nixlore.dev>
In-Reply-To: <363833@nixpkgs.nixlore.dev>
References: <363833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363833/commits/a7aedc9802c075691e108d196c1a61c6c028b01a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fm/fmtoy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fm/fmtoy/package.nix b/pkgs/by-name/fm/fmtoy/package.nix
index b110efff0436..e501052abaef 100644
--- a/pkgs/by-name/fm/fmtoy/package.nix
+++ b/pkgs/by-name/fm/fmtoy/package.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fmtoy";
-  version = "0-unstable-2024-06-11";
+  version = "0-unstable-2024-11-13";
 
   src = fetchFromGitHub {
     owner = "vampirefrog";
     repo = "fmtoy";
-    rev = "17d69350dcd7e2834e69f65420e5e3a8328b7e18";
+    rev = "6bf6a72bf35afd2fb3bdf17a97553d122751e391";
     fetchSubmodules = true;
-    hash = "sha256-to842vUWEWGSQkD09Q22whrdtZpbSlwaY5LSS208sP8=";
+    hash = "sha256-aAZUCI711d0FqKYcEIiEClH3hMcUzMzXF3XflpTTrjM=";
   };
 
   postPatch = ''
