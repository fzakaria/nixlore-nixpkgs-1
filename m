From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libquotient: 0.8.2 -> 0.9.1
Date: Thu, 12 Dec 2024 13:09:42 +0000
Message-ID: <364590.patch.be844bb3bb35@nixpkgs.nixlore.dev>
In-Reply-To: <364590@nixpkgs.nixlore.dev>
References: <364590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364590/commits/be844bb3bb353e8610ae7d3fa429866f710b606f
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libquotient/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libquotient/default.nix b/pkgs/development/libraries/libquotient/default.nix
index fcec989390b8..7964b19391bb 100644
--- a/pkgs/development/libraries/libquotient/default.nix
+++ b/pkgs/development/libraries/libquotient/default.nix
@@ -15,7 +15,7 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "libquotient";
-  version = "0.8.2";
+  version = "0.9.1";
 
   outputs = [
     "out"
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
     owner = "quotient-im";
     repo = "libQuotient";
     rev = version;
-    hash = "sha256-6sR/80r9qW9kMYqIi2FeXgb6M795XKzpvyE6eTaBsjA=";
+    hash = "sha256-R9ms3sYGdHaYKUMnZyBjw5KCik05k93vlvXMRtAXh5Y=";
   };
 
   nativeBuildInputs = [ cmake ];
