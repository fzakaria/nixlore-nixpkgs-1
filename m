From: "Honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libhangul: update license
Date: Sun, 11 May 2025 12:44:13 +0000
Message-ID: <406162.patch.496b0bed8ade@nixpkgs.nixlore.dev>
In-Reply-To: <406162@nixpkgs.nixlore.dev>
References: <406162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406162/commits/496b0bed8adef4709137b0f8a62c5eb6dbdefe90
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libhangul/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libhangul/package.nix b/pkgs/by-name/li/libhangul/package.nix
index 86b677c8aa2a..b913ddadaaa4 100644
--- a/pkgs/by-name/li/libhangul/package.nix
+++ b/pkgs/by-name/li/libhangul/package.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Core algorithm library for Korean input routines";
     mainProgram = "hangul";
     homepage = "https://github.com/libhangul/libhangul";
-    license = lib.licenses.lgpl21;
+    license = lib.licenses.lgpl21Plus;
     maintainers = with lib.maintainers; [
       ianwookim
       honnip
