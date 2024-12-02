From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inkscape: remove unused libsoup dependency
Date: Mon, 02 Dec 2024 00:20:50 +0000
Message-ID: <360916.patch.3c2d326cf02f@nixpkgs.nixlore.dev>
In-Reply-To: <360916@nixpkgs.nixlore.dev>
References: <360916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360916/commits/3c2d326cf02f1ff8c9bdc25f681e351d37331b74
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not used since 1.4:
https://gitlab.com/inkscape/inkscape/-/commit/a4959939e11b0253fbbaf12c3e1f11490b4328ab
(backport https://gitlab.com/inkscape/inkscape/-/commit/a739d30b02bef4b125c0a27e0d80b5d508a427ae)
---
 pkgs/applications/graphics/inkscape/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
index 62f485ff916e..e748a7b6d7ff 100644
--- a/pkgs/applications/graphics/inkscape/default.nix
+++ b/pkgs/applications/graphics/inkscape/default.nix
@@ -27,7 +27,6 @@
 , librevenge
 , librsvg
 , libsigcxx
-, libsoup
 , libvisio
 , libwpg
 , libXft
@@ -155,7 +154,6 @@ stdenv.mkDerivation rec {
     librevenge
     librsvg # for loading icons
     libsigcxx
-    libsoup
     libvisio
     libwpg
     libXft
