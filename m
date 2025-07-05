From: "Glenn Hartmann" <hartmann.glenn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tor: 0.4.8.16 -> 0.4.8.17
Date: Sat, 05 Jul 2025 20:23:54 +0000
Message-ID: <422787.patch.da6ccbe56e1f@nixpkgs.nixlore.dev>
In-Reply-To: <422787@nixpkgs.nixlore.dev>
References: <422787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422787/commits/da6ccbe56e1f25b1e947c13768095f8ddea3e175
X-GitHub-Login: glennhartmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://gitlab.torproject.org/tpo/core/tor/-/raw/release-0.4.8/ReleaseNotes
---
 pkgs/tools/security/tor/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/tor/default.nix b/pkgs/tools/security/tor/default.nix
index 76aec1462571..18aabfcd33c4 100644
--- a/pkgs/tools/security/tor/default.nix
+++ b/pkgs/tools/security/tor/default.nix
@@ -50,11 +50,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "tor";
-  version = "0.4.8.16";
+  version = "0.4.8.17";
 
   src = fetchurl {
     url = "https://dist.torproject.org/${pname}-${version}.tar.gz";
-    sha256 = "sha256-ZUDdN3oSD7jn0nUwqjt/9yoPpbT2cP4dZMmHwc/TkMs=";
+    sha256 = "sha256-ebRyXh1LiHueaP0JsNIkN3fVzjzUceU4WDvPb52M21Y=";
   };
 
   outputs = [
