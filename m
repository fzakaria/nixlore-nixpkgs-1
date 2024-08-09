From: =?utf-8?q?Nikodem_Rabuli=C5=84ski?= <nikodem@rabulinski.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zitadel: add nrabulinski as maintainer
Date: Fri, 09 Aug 2024 21:46:53 +0000
Message-ID: <333541.patch.27da1e55172d@nixpkgs.nixlore.dev>
In-Reply-To: <333541@nixpkgs.nixlore.dev>
References: <333541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333541/commits/27da1e55172dd1df9be96fcffdd1a162907fead3
X-GitHub-Login: nrabulinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/zitadel/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/zi/zitadel/package.nix b/pkgs/by-name/zi/zitadel/package.nix
index 567bd93f6961..93dc2dcacd03 100644
--- a/pkgs/by-name/zi/zitadel/package.nix
+++ b/pkgs/by-name/zi/zitadel/package.nix
@@ -148,6 +148,6 @@ buildGoModule rec {
     platforms = platforms.linux ++ platforms.darwin;
     license = licenses.asl20;
     sourceProvenance = [ sourceTypes.fromSource ];
-    maintainers = [ ];
+    maintainers = [ maintainers.nrabulinski ];
   };
 }
