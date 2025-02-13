From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spidermonkey: pin icu75
Date: Thu, 13 Feb 2025 16:23:46 +0000
Message-ID: <381810.patch.7390bc405af2@nixpkgs.nixlore.dev>
In-Reply-To: <381810@nixpkgs.nixlore.dev>
References: <381810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381810/commits/7390bc405af2dbc15b6c24fd9057a7fee34b5596
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/spidermonkey/common.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/interpreters/spidermonkey/common.nix b/pkgs/development/interpreters/spidermonkey/common.nix
index f4f0024107ba..5b2917393637 100644
--- a/pkgs/development/interpreters/spidermonkey/common.nix
+++ b/pkgs/development/interpreters/spidermonkey/common.nix
@@ -14,20 +14,16 @@
   perl,
   pkg-config,
   python3,
-  python39,
   python311,
   rust-cbindgen,
   rustPlatform,
   rustc,
   which,
   zip,
-  autoconf213,
-  yasm,
   xcbuild,
 
   # runtime
-  icu,
-  icu67,
+  icu75,
   nspr,
   readline,
   zlib,
@@ -96,7 +92,7 @@ stdenv.mkDerivation (finalAttrs: rec {
 
   buildInputs =
     [
-      icu
+      icu75
       nspr
       readline
       zlib
