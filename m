From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] sway-contrib.grimshot: add grep to wrapper
Date: Tue, 28 May 2024 13:48:29 +0000
Message-ID: <315364.patch.d1a1ad9af37c@nixpkgs.nixlore.dev>
In-Reply-To: <315364@nixpkgs.nixlore.dev>
References: <315364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315364/commits/d1a1ad9af37ca84e9fa7b05a1227b932dcd224e0
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/sway-contrib/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/sway-contrib/default.nix b/pkgs/applications/misc/sway-contrib/default.nix
index 4ddca21774e0..944503ae17cf 100644
--- a/pkgs/applications/misc/sway-contrib/default.nix
+++ b/pkgs/applications/misc/sway-contrib/default.nix
@@ -9,6 +9,7 @@
 , slurp
 , grim
 , jq
+, gnugrep
 , bash
 
 , python3Packages
@@ -57,6 +58,7 @@ grimshot = stdenvNoCC.mkDerivation {
         slurp
         grim
         jq
+        gnugrep
         ] }"
   '';
 
