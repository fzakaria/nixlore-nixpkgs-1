From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/28] manaplus: add missing libX11
Date: Wed, 02 Apr 2025 14:20:21 +0000
Message-ID: <395499.patch.c4a55c2aa4ab@nixpkgs.nixlore.dev>
In-Reply-To: <395499@nixpkgs.nixlore.dev>
References: <395499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395499/commits/c4a55c2aa4ab22572c62a4fcae3ba69e17be6934
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/manaplus/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ma/manaplus/package.nix b/pkgs/by-name/ma/manaplus/package.nix
index f6390f2f0f92..cb30d88c53cd 100644
--- a/pkgs/by-name/ma/manaplus/package.nix
+++ b/pkgs/by-name/ma/manaplus/package.nix
@@ -13,6 +13,7 @@
   curl,
   libxml2,
   libpng,
+  libX11,
   pkg-config,
   libGL,
   autoreconfHook,
@@ -53,6 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     curl
     libGL
     libpng
+    libX11
     libxml2
     physfs
     zlib
