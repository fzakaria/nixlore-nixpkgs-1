From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hcledit: 0.2.15 -> 0.2.16
Date: Wed, 05 Feb 2025 13:30:54 +0000
Message-ID: <379611.patch.55f2fbb04d38@nixpkgs.nixlore.dev>
In-Reply-To: <379611@nixpkgs.nixlore.dev>
References: <379611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379611/commits/55f2fbb04d386bc4d5578007bbaef0b447d7b4e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hc/hcledit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hc/hcledit/package.nix b/pkgs/by-name/hc/hcledit/package.nix
index 671dfb4ed383..7b1c0984a67d 100644
--- a/pkgs/by-name/hc/hcledit/package.nix
+++ b/pkgs/by-name/hc/hcledit/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "hcledit";
-  version = "0.2.15";
+  version = "0.2.16";
 
   src = fetchFromGitHub {
     owner = "minamijoyo";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-EJSV7CsxnRCsVcqsJcImqeELdeg6Mnf7N6S9TlMbTaE=";
+    hash = "sha256-ULoqb9+GQB+Rg5p/Lqa1gHvZDDAmcfNE6FOK/R5mVK8=";
   };
 
-  vendorHash = "sha256-G6jmdosQHBA+n7MgVAlzdSTqPYb5d+k4b4EzAI384FQ=";
+  vendorHash = "sha256-V7Ppb5u6to8bc0TWgJirC04N9lMOYav/dgEPWHzvGro=";
 
   meta = with lib; {
     description = "Command line editor for HCL";
