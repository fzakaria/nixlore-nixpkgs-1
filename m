From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mozcdic-ut-place-names: 0-unstable-2024-09-03 -> 0-unstable-2024-10-12
Date: Mon, 21 Oct 2024 07:24:37 +0000
Message-ID: <350169.patch.fc4c4be8046c@nixpkgs.nixlore.dev>
In-Reply-To: <350169@nixpkgs.nixlore.dev>
References: <350169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350169/commits/fc4c4be8046c94999bdd17be1b11168292e23203
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mozcdic-ut-place-names/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mozcdic-ut-place-names/package.nix b/pkgs/by-name/mo/mozcdic-ut-place-names/package.nix
index 8cfb509f5b43..9253bb94f0e9 100644
--- a/pkgs/by-name/mo/mozcdic-ut-place-names/package.nix
+++ b/pkgs/by-name/mo/mozcdic-ut-place-names/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "mozcdic-ut-place-names";
-  version = "0-unstable-2024-09-03";
+  version = "0-unstable-2024-10-12";
 
   src = fetchFromGitHub {
     owner = "utuhiro78";
     repo = "mozcdic-ut-place-names";
-    rev = "4525819546a26fc994d7ca4a2e883fde14bf908c";
-    hash = "sha256-oiSBR2QhOYyurftdEn2w6hNK1ucddlvLqGTiZk9G/4k=";
+    rev = "888a977a3f30451e8f286ef8eaf2f9be169234cb";
+    hash = "sha256-UL3ik/CxmRM7m0AXS+UNQEipCDS8pH+AheIMx6xqAaU=";
   };
 
   installPhase = ''
