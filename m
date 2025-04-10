From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] labwc-tweaks-gtk: 0-unstable-2025-03-07 -> 0-unstable-2025-04-01
Date: Thu, 10 Apr 2025 14:54:22 +0000
Message-ID: <397701.patch.f6ec358124d9@nixpkgs.nixlore.dev>
In-Reply-To: <397701@nixpkgs.nixlore.dev>
References: <397701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397701/commits/f6ec358124d939dcca2701c0d58f5d0fa90191f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/labwc-tweaks-gtk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/labwc-tweaks-gtk/package.nix b/pkgs/by-name/la/labwc-tweaks-gtk/package.nix
index 0a51e378b091..da3760f9e31a 100644
--- a/pkgs/by-name/la/labwc-tweaks-gtk/package.nix
+++ b/pkgs/by-name/la/labwc-tweaks-gtk/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "labwc-tweaks-gtk";
-  version = "0-unstable-2025-03-07";
+  version = "0-unstable-2025-04-01";
 
   src = fetchFromGitHub {
     owner = "labwc";
     repo = "labwc-tweaks-gtk";
-    rev = "24635c72d4da21df0b66fa23fb4a15686d257521";
-    hash = "sha256-rDmY4+xUBv6Vw150X/3rP5bhW8Dmd8zEAyt86/c1+ss=";
+    rev = "b1779b293f1d0b07b328a6cbbfb5b1c4e3529d97";
+    hash = "sha256-K2f1ztuhi3+btc41/1FYVvTBnPEVM5XQmlJxW7y9MlY=";
   };
 
   nativeBuildInputs = [
