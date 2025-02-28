From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] masterpdfeditor: 5.9.86 -> 5.9.87
Date: Fri, 28 Feb 2025 06:16:45 +0000
Message-ID: <385737.patch.391f429e96ca@nixpkgs.nixlore.dev>
In-Reply-To: <385737@nixpkgs.nixlore.dev>
References: <385737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385737/commits/391f429e96ca9f188a709e5a6c94185fde411271
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/masterpdfeditor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/masterpdfeditor/package.nix b/pkgs/by-name/ma/masterpdfeditor/package.nix
index 719eeb88bda6..f99261d7c4f7 100644
--- a/pkgs/by-name/ma/masterpdfeditor/package.nix
+++ b/pkgs/by-name/ma/masterpdfeditor/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation rec {
   pname = "masterpdfeditor";
-  version = "5.9.86";
+  version = "5.9.87";
 
   src =
     let
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
         aarch64-linux = "https://code-industry.net/public/master-pdf-editor-${version}-qt5.arm64.tar.gz";
       };
       hash = selectSystem {
-        x86_64-linux = "sha256-QBwcsEz13+EdgkKJRdmdsb6f3dt3N6WR/EEACdWbYNo=";
+        x86_64-linux = "sha256-KDHwNq6+OOkZhzMSQNUKUqz7ojme3XidyMXhnqRuG9Y=";
         aarch64-linux = "sha256-OTn5Z82fRMLQwVSLwoGAaj9c9SfEicyl8e1A1ICOUf0=";
       };
     };
