From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] adobe-reader: add onny as maintainer
Date: Thu, 12 Dec 2024 12:36:14 +0000
Message-ID: <364580.patch.517d1d2e7182@nixpkgs.nixlore.dev>
In-Reply-To: <364580@nixpkgs.nixlore.dev>
References: <364580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364580/commits/517d1d2e718209c13471d42c7e6d64129cfd38d7
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/adobe-reader/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/adobe-reader/default.nix b/pkgs/applications/misc/adobe-reader/default.nix
index a05c40ae89a0..5a2ef03ac313 100644
--- a/pkgs/applications/misc/adobe-reader/default.nix
+++ b/pkgs/applications/misc/adobe-reader/default.nix
@@ -93,5 +93,6 @@ stdenv.mkDerivation rec {
       "See: https://www.cvedetails.com/product/497/Adobe-Acrobat-Reader.html?vendor_id=53"
     ];
     platforms = [ "i686-linux" ];
+    maintainers = with lib.maintainers; [ onny ];
   };
 }
