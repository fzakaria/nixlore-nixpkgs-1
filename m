From: "sanana" <umutinanerdogan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] refind: add johnrtitor as maintainer
Date: Mon, 10 Mar 2025 17:33:49 +0000
Message-ID: <388761.patch.d43fa3231a38@nixpkgs.nixlore.dev>
In-Reply-To: <388761@nixpkgs.nixlore.dev>
References: <388761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388761/commits/d43fa3231a38e272ffcb0df42af97e782553c8ce
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Authored-By: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 pkgs/by-name/re/refind/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/refind/package.nix b/pkgs/by-name/re/refind/package.nix
index 24c108f1423a..29f684f86ef8 100644
--- a/pkgs/by-name/re/refind/package.nix
+++ b/pkgs/by-name/re/refind/package.nix
@@ -173,7 +173,7 @@ stdenv.mkDerivation rec {
       Linux kernels that provide EFI stub support.
     '';
     homepage = "http://refind.sourceforge.net/";
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ johnrtitor ];
     platforms = [
       "i686-linux"
       "x86_64-linux"
