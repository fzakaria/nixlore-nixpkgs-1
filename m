From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libplctag: 2.6.3 -> 2.6.4
Date: Fri, 11 Apr 2025 01:38:19 +0000
Message-ID: <397851.patch.8ff91b075307@nixpkgs.nixlore.dev>
In-Reply-To: <397851@nixpkgs.nixlore.dev>
References: <397851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397851/commits/8ff91b07530766f253ceba81b7aa8d37640d7fa4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libplctag/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libplctag/package.nix b/pkgs/by-name/li/libplctag/package.nix
index b83fb999b2aa..15a07807b564 100644
--- a/pkgs/by-name/li/libplctag/package.nix
+++ b/pkgs/by-name/li/libplctag/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libplctag";
-  version = "2.6.3";
+  version = "2.6.4";
 
   src = fetchFromGitHub {
     owner = "libplctag";
     repo = "libplctag";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HUog7Tlm4jiqYXk22dziumCA/68c35+OwnTNYu9mV5E=";
+    hash = "sha256-pk+N78MITI8G+LHyc6fXhqWeLyCOdUEkPePM2RtpMCE=";
   };
 
   env = {
