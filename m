From: "hellodword" <46193371+hellodword@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ida-free: fix hash mismatchin of icon
Date: Fri, 18 Oct 2024 02:36:19 +0000
Message-ID: <349440.patch.6b3d803ddddc@nixpkgs.nixlore.dev>
In-Reply-To: <349440@nixpkgs.nixlore.dev>
References: <349440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349440/commits/6b3d803ddddc6ad7612e16986aaee95fdd243859
X-GitHub-Login: hellodword
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/id/ida-free/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/id/ida-free/package.nix b/pkgs/by-name/id/ida-free/package.nix
index 594163049b3a..d825ade468d9 100644
--- a/pkgs/by-name/id/ida-free/package.nix
+++ b/pkgs/by-name/id/ida-free/package.nix
@@ -36,7 +36,6 @@ stdenv.mkDerivation rec {
 
   icon = fetchurl {
     urls = [
-      "https://www.hex-rays.com/products/ida/news/8_1/images/icon_free.png"
       "https://web.archive.org/web/20221105181231if_/https://hex-rays.com/products/ida/news/8_1/images/icon_free.png"
     ];
     hash = "sha256-widkv2VGh+eOauUK/6Sz/e2auCNFAsc8n9z0fdrSnW0=";
