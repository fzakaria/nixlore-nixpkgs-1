From: "usertam" <code@usertam.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libfaketime: add usertam to maintainers
Date: Sat, 07 Jun 2025 15:56:22 +0000
Message-ID: <414782.patch.e4c81586ef3f@nixpkgs.nixlore.dev>
In-Reply-To: <414782@nixpkgs.nixlore.dev>
References: <414782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414782/commits/e4c81586ef3fa7c1202a33bcc71b818ae5d90e45
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfaketime/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libfaketime/package.nix b/pkgs/by-name/li/libfaketime/package.nix
index 72601edd0ef7..1d7a43bd0833 100644
--- a/pkgs/by-name/li/libfaketime/package.nix
+++ b/pkgs/by-name/li/libfaketime/package.nix
@@ -60,7 +60,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/wolfcw/libfaketime/";
     license = lib.licenses.gpl2;
     platforms = lib.platforms.all;
-    maintainers = [ lib.maintainers.bjornfor ];
+    maintainers = with lib.maintainers; [
+      bjornfor
+      usertam
+    ];
     mainProgram = "faketime";
   };
 })
