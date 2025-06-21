From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] qq: add prince213 to maintainers
Date: Sat, 21 Jun 2025 13:22:39 +0000
Message-ID: <418748.patch.eb5f7fc44a78@nixpkgs.nixlore.dev>
In-Reply-To: <418748@nixpkgs.nixlore.dev>
References: <418748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418748/commits/eb5f7fc44a78d8588120ebfefcdf1378692a69ee
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2e92942bd137f5a1811fef64a1094bfa59ca98b4)
---
 pkgs/by-name/qq/qq/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/qq/qq/package.nix b/pkgs/by-name/qq/qq/package.nix
index b5cf57432e8b..715aba6b6668 100644
--- a/pkgs/by-name/qq/qq/package.nix
+++ b/pkgs/by-name/qq/qq/package.nix
@@ -128,8 +128,9 @@ stdenv.mkDerivation {
     license = lib.licenses.unfree;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with lib.maintainers; [
-      fee1-dead
       bot-wxt1221
+      fee1-dead
+      prince213
     ];
   };
 }
