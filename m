From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blender: 4.4.0 -> 4.4.1
Date: Tue, 22 Apr 2025 04:29:43 +0000
Message-ID: <400728.patch.2745f0ddb413@nixpkgs.nixlore.dev>
In-Reply-To: <400728@nixpkgs.nixlore.dev>
References: <400728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400728/commits/2745f0ddb413d70bf0e4fa3c262aefbd5d2aed72
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blender/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
index 87dbe51ba6b5..ea942a8ec9f6 100644
--- a/pkgs/by-name/bl/blender/package.nix
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -112,12 +112,12 @@ in
 
 stdenv'.mkDerivation (finalAttrs: {
   pname = "blender";
-  version = "4.4.0";
+  version = "4.4.1";
 
   srcs = fetchzip {
     name = "source";
     url = "https://download.blender.org/source/blender-${finalAttrs.version}.tar.xz";
-    hash = "sha256-pAzOayAPyRYgTixAyg2prkUtI70uFulRuBYhgU9ZNw4=";
+    hash = "sha256-5MsJ7UFpwwtaq905CiTkas/qPYOaeiacSSl3qu9h5w0=";
   };
 
   patches = [ ] ++ lib.optional stdenv.hostPlatform.isDarwin ./darwin.patch;
