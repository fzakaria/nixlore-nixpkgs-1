From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] adns: update licence
Date: Mon, 11 Nov 2024 10:17:44 +0000
Message-ID: <355171.patch.3f94e7e68c68@nixpkgs.nixlore.dev>
In-Reply-To: <355171@nixpkgs.nixlore.dev>
References: <355171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355171/commits/3f94e7e68c682c9269f2d5a9857fe77d84657944
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adns/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ad/adns/package.nix b/pkgs/by-name/ad/adns/package.nix
index 8570de37f8a4..509f2ed7fd3e 100644
--- a/pkgs/by-name/ad/adns/package.nix
+++ b/pkgs/by-name/ad/adns/package.nix
@@ -58,7 +58,12 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "http://www.chiark.greenend.org.uk/~ian/adns/";
     description = "Asynchronous DNS Resolver Library";
-    license = lib.licenses.lgpl2;
+    license = [
+      lib.licenses.gpl3Plus
+
+      # `adns.h` only
+      lib.licenses.lgpl2Plus
+    ];
     platforms = lib.platforms.unix;
   };
 })
