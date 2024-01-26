From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] bulk-extractor{,_1}: add h7x4 to maintainers
Date: Fri, 26 Jan 2024 06:43:47 +0000
Message-ID: <283930.patch.036ca22933d7@nixpkgs.nixlore.dev>
In-Reply-To: <283930@nixpkgs.nixlore.dev>
References: <283930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283930/commits/036ca22933d78845d273e74fe765796205f82cb1
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bulk-extractor/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bu/bulk-extractor/common.nix b/pkgs/by-name/bu/bulk-extractor/common.nix
index 2412760047f6..4687fde956e1 100644
--- a/pkgs/by-name/bu/bulk-extractor/common.nix
+++ b/pkgs/by-name/bu/bulk-extractor/common.nix
@@ -13,7 +13,7 @@
     homepage = "https://github.com/simsong/bulk_extractor";
     downloadPage = "http://downloads.digitalcorpora.org/downloads/bulk_extractor/";
     changelog = "https://github.com/simsong/bulk_extractor/blob/${finalAttrs.src.rev}/ChangeLog";
-    maintainers = with maintainers; [ d3vil0p3r ];
+    maintainers = with maintainers; [ d3vil0p3r h7x4 ];
     platforms = with platforms; unix ++ windows;
     license = with licenses; [
       mit
