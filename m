From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mozcdic-ut-neologd: 0-unstable-2024-07-28 -> 0-unstable-2024-10-12
Date: Mon, 21 Oct 2024 08:53:30 +0000
Message-ID: <350190.patch.4112fd7ab9bc@nixpkgs.nixlore.dev>
In-Reply-To: <350190@nixpkgs.nixlore.dev>
References: <350190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350190/commits/4112fd7ab9bc4b4f8015df87a7c1bbab7af2d0ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mozcdic-ut-neologd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mozcdic-ut-neologd/package.nix b/pkgs/by-name/mo/mozcdic-ut-neologd/package.nix
index 686fe1e9fefb..a0c5b3761b59 100644
--- a/pkgs/by-name/mo/mozcdic-ut-neologd/package.nix
+++ b/pkgs/by-name/mo/mozcdic-ut-neologd/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "mozcdic-ut-neologd";
-  version = "0-unstable-2024-07-28";
+  version = "0-unstable-2024-10-12";
 
   src = fetchFromGitHub {
     owner = "utuhiro78";
     repo = "mozcdic-ut-neologd";
-    rev = "b7035b88db25ad1a933f05a33f193711c6c3b2db";
-    hash = "sha256-JPTrWaDtdNs/Z0uLRwaS8Qc/l4/Y7NtwLanivyefXnk=";
+    rev = "d37f0514dd8c4057f2f94a92617ac7994ece3519";
+    hash = "sha256-Vj/5SNe5kC07qQRAOuqRZScoOpUXjLdX0JsakNm9tfk=";
   };
 
   installPhase = ''
