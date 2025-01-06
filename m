From: "Guilherme Ananias" <iamguilhermeananias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] calibre: add noghartt as maintainer
Date: Mon, 06 Jan 2025 13:29:37 +0000
Message-ID: <371442.patch.5cca111f0398@nixpkgs.nixlore.dev>
In-Reply-To: <371442@nixpkgs.nixlore.dev>
References: <371442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371442/commits/5cca111f0398e4de58fd8ace24413b757403df90
X-GitHub-Login: noghartt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calibre/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
index 2079e36aa4d3..d72d3537db31 100644
--- a/pkgs/by-name/ca/calibre/package.nix
+++ b/pkgs/by-name/ca/calibre/package.nix
@@ -21,7 +21,7 @@ let
     '';
     changelog = "https://github.com/kovidgoyal/calibre/releases/tag/v${version}";
     license = if unrarSupport then licenses.unfreeRedistributable else licenses.gpl3Plus;
-    maintainers = with maintainers; [ pSub ];
+    maintainers = with maintainers; [ pSub noghartt ];
     platforms = platforms.unix ++ platforms.darwin;
   };
 in
