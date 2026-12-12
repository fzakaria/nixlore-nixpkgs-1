From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jqp: 0.8.0 -> 0.9.0
Date: Sat, 12 Dec 2026 04:37:27 +0000
Message-ID: <601163.patch.f3a5d6099c7d@nixpkgs.nixlore.dev>
In-Reply-To: <601163@nixpkgs.nixlore.dev>
References: <601163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601163/commits/f3a5d6099c7de13466cfabaf2430bdb909de76ff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jq/jqp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jq/jqp/package.nix b/pkgs/by-name/jq/jqp/package.nix
index d38698228b97..3a5a07bf0a38 100644
--- a/pkgs/by-name/jq/jqp/package.nix
+++ b/pkgs/by-name/jq/jqp/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "jqp";
-  version = "0.8.0";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "noahgorstein";
     repo = "jqp";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-pCWvmX6VvcKlPoMkVGfVkPTOx+sE+v2ey39/jOhgtsg=";
+    sha256 = "sha256-UUqwd3K2yzKIgjsWI8/jz9ZXWkTiBebTyR199h4NLMY=";
   };
 
-  vendorHash = "sha256-FBAf+np/8Zy+p1mPyP1O8md2sAkkeiFu60UYtkszG8g=";
+  vendorHash = "sha256-xBabPXz2rp30RV5VdgPKauay0P2wxDesGkedyYbNy7U=";
 
   subPackages = [ "." ];
 
