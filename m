From: "Bintang Adiputra Pratama" <bintangadiputra@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keymapper: 4.5.2 -> 4.6.0
Date: Thu, 08 Aug 2024 03:22:05 +0000
Message-ID: <333148.patch.2bf2f493a639@nixpkgs.nixlore.dev>
In-Reply-To: <333148@nixpkgs.nixlore.dev>
References: <333148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333148/commits/2bf2f493a639cb2a2ba5c0d86531c54f55d7fa04
X-GitHub-Login: spitulax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/keymapper/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/inputmethods/keymapper/default.nix b/pkgs/tools/inputmethods/keymapper/default.nix
index add1176f82c1..46ed422f6913 100644
--- a/pkgs/tools/inputmethods/keymapper/default.nix
+++ b/pkgs/tools/inputmethods/keymapper/default.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "keymapper";
-  version = "4.5.2";
+  version = "4.6.0";
 
   src = fetchFromGitHub {
     owner = "houmain";
     repo = "keymapper";
     rev = finalAttrs.version;
-    hash = "sha256-qBYezQdm1ZKSB+eylJYxiP891t77sA4I9IlTAsfDyC4=";
+    hash = "sha256-xHnCRn7fGo46T5rs9BtvEAEdxCY08zDTUipbbl6OUlU=";
   };
 
   # all the following must be in nativeBuildInputs
