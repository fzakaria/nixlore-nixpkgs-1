From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/28] lagrange: add missing libX11
Date: Wed, 02 Apr 2025 14:20:11 +0000
Message-ID: <395499.patch.634445ac291c@nixpkgs.nixlore.dev>
In-Reply-To: <395499@nixpkgs.nixlore.dev>
References: <395499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395499/commits/634445ac291cd7a3a172ab52db7c5bb17db629e4
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/lagrange/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/browsers/lagrange/default.nix b/pkgs/applications/networking/browsers/lagrange/default.nix
index b0147b551828..482a692d164a 100644
--- a/pkgs/applications/networking/browsers/lagrange/default.nix
+++ b/pkgs/applications/networking/browsers/lagrange/default.nix
@@ -9,6 +9,7 @@
   harfbuzz,
   libogg,
   libwebp,
+  libX11,
   mpg123,
   opusfile,
   SDL2,
@@ -44,6 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
       harfbuzz
       libogg
       libwebp
+      libX11
       mpg123
       opusfile
       SDL2
