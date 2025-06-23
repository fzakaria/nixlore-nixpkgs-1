From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] gn: add marcin-serwin to maintainers
Date: Mon, 23 Jun 2025 18:19:09 +0000
Message-ID: <419337.patch.d654f142e7ea@nixpkgs.nixlore.dev>
In-Reply-To: <419337@nixpkgs.nixlore.dev>
References: <419337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419337/commits/d654f142e7eabd54d62e1cbea19b37b44390904e
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/gn/gn/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gn/gn/package.nix b/pkgs/by-name/gn/gn/package.nix
index b6c90306e030..65e7f997ed4f 100644
--- a/pkgs/by-name/gn/gn/package.nix
+++ b/pkgs/by-name/gn/gn/package.nix
@@ -88,6 +88,7 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [
       stesie
       matthewbauer
+      marcin-serwin
     ];
   };
 }
