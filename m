From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polypane: 24.0.2 -> 24.1.2
Date: Mon, 26 May 2025 07:05:27 +0000
Message-ID: <411033.patch.8040b7db8e49@nixpkgs.nixlore.dev>
In-Reply-To: <411033@nixpkgs.nixlore.dev>
References: <411033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411033/commits/8040b7db8e4955dd87dd25c059fcbe939439c617
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polypane/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/polypane/package.nix b/pkgs/by-name/po/polypane/package.nix
index f8446111cc8d..c77156b99f77 100644
--- a/pkgs/by-name/po/polypane/package.nix
+++ b/pkgs/by-name/po/polypane/package.nix
@@ -6,12 +6,12 @@
 
 let
   pname = "polypane";
-  version = "24.0.2";
+  version = "24.1.2";
 
   src = fetchurl {
     url = "https://github.com/firstversionist/${pname}/releases/download/v${version}/${pname}-${version}.AppImage";
     name = "${pname}-${version}.AppImage";
-    sha256 = "sha256-iO2589e2L1q5xEoIvSUV8QBpn/uHp/FBLMFeXDgIdVY=";
+    sha256 = "sha256-fFZP8RfAjlgZB/57sbEQ3pzQCNX+9Nd2jdcRUD8TJeo=";
   };
 
   appimageContents = appimageTools.extractType2 {
