From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ironwail: fix missing libGL
Date: Thu, 03 Apr 2025 07:01:57 +0000
Message-ID: <395680.patch.c87e7f23f0ee@nixpkgs.nixlore.dev>
In-Reply-To: <395680@nixpkgs.nixlore.dev>
References: <395680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395680/commits/c87e7f23f0eee8f1810763b6a41dfd68f6a9e86f
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/ironwail/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ir/ironwail/package.nix b/pkgs/by-name/ir/ironwail/package.nix
index f9a6a13e8e62..34a932fe4b67 100644
--- a/pkgs/by-name/ir/ironwail/package.nix
+++ b/pkgs/by-name/ir/ironwail/package.nix
@@ -10,6 +10,7 @@
   libopus,
   opusfile,
   libogg,
+  libGL,
   curl,
   libxmp,
   mpg123,
@@ -36,6 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     vulkan-headers
     gzip
+    libGL
     libvorbis
     libmad
     flac
