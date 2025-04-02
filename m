From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/28] logstalgia: add missing libX11
Date: Wed, 02 Apr 2025 14:20:20 +0000
Message-ID: <395499.patch.db355161b8b6@nixpkgs.nixlore.dev>
In-Reply-To: <395499@nixpkgs.nixlore.dev>
References: <395499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395499/commits/db355161b8b6160c0476b75b6ccd51133fb2c18d
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/logstalgia/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/lo/logstalgia/package.nix b/pkgs/by-name/lo/logstalgia/package.nix
index 3b4ea626225e..b35cb5fbb61a 100644
--- a/pkgs/by-name/lo/logstalgia/package.nix
+++ b/pkgs/by-name/lo/logstalgia/package.nix
@@ -12,6 +12,7 @@
   glew,
   libGLU,
   libGL,
+  libX11,
   boost,
   glm,
   freetype,
@@ -33,6 +34,7 @@ stdenv.mkDerivation rec {
     ftgl
     libpng
     libjpeg
+    libX11
     pcre
     SDL2_image
     libGLU
