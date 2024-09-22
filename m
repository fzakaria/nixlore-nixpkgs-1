From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mozcdic-ut-place-names: 0-unstable-2024-08-06 -> 0-unstable-2024-09-03
Date: Sun, 22 Sep 2024 08:28:24 +0000
Message-ID: <343670.patch.c330a6a304f6@nixpkgs.nixlore.dev>
In-Reply-To: <343670@nixpkgs.nixlore.dev>
References: <343670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343670/commits/c330a6a304f6d2c1aa1c981642ec7e9c5f732517
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mozcdic-ut-place-names/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mozcdic-ut-place-names/package.nix b/pkgs/by-name/mo/mozcdic-ut-place-names/package.nix
index b666aa027909..8cfb509f5b43 100644
--- a/pkgs/by-name/mo/mozcdic-ut-place-names/package.nix
+++ b/pkgs/by-name/mo/mozcdic-ut-place-names/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "mozcdic-ut-place-names";
-  version = "0-unstable-2024-08-06";
+  version = "0-unstable-2024-09-03";
 
   src = fetchFromGitHub {
     owner = "utuhiro78";
     repo = "mozcdic-ut-place-names";
-    rev = "e606f2336b79bf0fa7fad3a0eb6a1a9baebafcb9";
-    hash = "sha256-IKn5ge8OiAidAmqr5+F7f4b1nUPa0ZT0n+5PfvkJKAs=";
+    rev = "4525819546a26fc994d7ca4a2e883fde14bf908c";
+    hash = "sha256-oiSBR2QhOYyurftdEn2w6hNK1ucddlvLqGTiZk9G/4k=";
   };
 
   installPhase = ''
