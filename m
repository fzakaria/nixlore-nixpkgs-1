From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] zotero-beta: add downloadPage
Date: Wed, 21 May 2025 16:14:41 +0000
Message-ID: <409474.patch.911f6937179f@nixpkgs.nixlore.dev>
In-Reply-To: <409474@nixpkgs.nixlore.dev>
References: <409474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409474/commits/911f6937179fea9e84286e81d9f8fed49d3dbfe7
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zotero-beta/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/zo/zotero-beta/package.nix b/pkgs/by-name/zo/zotero-beta/package.nix
index 321c9521450b..4e37931c59dd 100644
--- a/pkgs/by-name/zo/zotero-beta/package.nix
+++ b/pkgs/by-name/zo/zotero-beta/package.nix
@@ -118,6 +118,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     homepage = "https://www.zotero.org";
+    downloadPage = "https://www.zotero.org/support/beta_builds";
     description = "Collect, organize, cite, and share your research sources";
     mainProgram = "zotero";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
