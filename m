From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mozcdic-ut-jawiki: 0-unstable-2024-08-23 -> 0-unstable-2024-09-21
Date: Sun, 22 Sep 2024 08:57:08 +0000
Message-ID: <343674.patch.87be1ce3af6f@nixpkgs.nixlore.dev>
In-Reply-To: <343674@nixpkgs.nixlore.dev>
References: <343674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343674/commits/87be1ce3af6fe29d65090bc0482f0e8218a65b4d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mozcdic-ut-jawiki/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mozcdic-ut-jawiki/package.nix b/pkgs/by-name/mo/mozcdic-ut-jawiki/package.nix
index 6dcc2f803106..f65a5d10a00f 100644
--- a/pkgs/by-name/mo/mozcdic-ut-jawiki/package.nix
+++ b/pkgs/by-name/mo/mozcdic-ut-jawiki/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "mozcdic-ut-jawiki";
-  version = "0-unstable-2024-08-23";
+  version = "0-unstable-2024-09-21";
 
   src = fetchFromGitHub {
     owner = "utuhiro78";
     repo = "mozcdic-ut-jawiki";
-    rev = "08814f70cc0cc9b0f4757fa46f40d918dfd7073d";
-    hash = "sha256-Sfw5cNXuno3aSUUPy9c3HODIu9cVSmskTwibD8w8jaM=";
+    rev = "c7bec6a8df7a3f893646bb8c017033499a8350be";
+    hash = "sha256-fjIOGT3SYKLtL31QfZVNT4vKMNuHy1YAKFVjf82BWMQ=";
   };
 
   installPhase = ''
