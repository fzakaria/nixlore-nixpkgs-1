From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] xournalpp: depend on PortAudio C++ bindings
Date: Mon, 31 Mar 2025 19:24:11 +0000
Message-ID: <394989.patch.a1e0c0081b40@nixpkgs.nixlore.dev>
In-Reply-To: <394989@nixpkgs.nixlore.dev>
References: <394989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394989/commits/a1e0c0081b40aa96683a2e235bcf3a495869826a
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xo/xournalpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xo/xournalpp/package.nix b/pkgs/by-name/xo/xournalpp/package.nix
index 37760fc9dff3..723cbea2a2ba 100644
--- a/pkgs/by-name/xo/xournalpp/package.nix
+++ b/pkgs/by-name/xo/xournalpp/package.nix
@@ -22,7 +22,7 @@
   libzip,
   pcre,
   poppler,
-  portaudio,
+  portaudiocpp,
   qpdf,
   zlib,
   # plugins
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     libzip
     pcre
     poppler
-    portaudio
+    portaudiocpp
     qpdf
     zlib
   ]
