From: "oatbiscuits" <150420451+oatbiscuits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/applications/office/zotero/zotero_7.nix
Date: Tue, 13 Feb 2024 10:46:18 +0000
Message-ID: <288503.patch.80f7b25bf7c7@nixpkgs.nixlore.dev>
In-Reply-To: <288503@nixpkgs.nixlore.dev>
References: <288503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288503/commits/80f7b25bf7c77805563586e4318733f2155a8a43
X-GitHub-Login: oatbiscuits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Schütz <github@dotlambda.de>
---
 pkgs/applications/office/zotero/zotero_7.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/office/zotero/zotero_7.nix b/pkgs/applications/office/zotero/zotero_7.nix
index 62d28fe0ee98..e59eae4d514b 100644
--- a/pkgs/applications/office/zotero/zotero_7.nix
+++ b/pkgs/applications/office/zotero/zotero_7.nix
@@ -44,7 +44,7 @@
 
 stdenv.mkDerivation rec {
   pname = "zotero";
-  version = "7.0.0-beta.58%2B2665090aa";
+  version = "7.0.0-beta.58+2665090aa";
 
   src = fetchurl {
     url = "https://download.zotero.org/client/beta/${version}/Zotero-${version}_linux-x86_64.tar.bz2";
