From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.emacspeak: 59.0 -> 60.0
Date: Tue, 28 May 2024 17:18:48 +0000
Message-ID: <315408.patch.109aeea389de@nixpkgs.nixlore.dev>
In-Reply-To: <315408@nixpkgs.nixlore.dev>
References: <315408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315408/commits/109aeea389debd76de8b76f9e4d015f4d90f537d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emacspeak/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/em/emacspeak/package.nix b/pkgs/by-name/em/emacspeak/package.nix
index 6be5907fe188..3f2a584f909b 100644
--- a/pkgs/by-name/em/emacspeak/package.nix
+++ b/pkgs/by-name/em/emacspeak/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "emacspeak";
-  version = "59.0";
+  version = "60.0";
 
   src = fetchFromGitHub {
     owner = "tvraman";
     repo = "emacspeak";
     rev = finalAttrs.version;
-    hash = "sha256-npS/wlqI7nBde/2S/rzp79jdfYXIIhgsVs5VizxEDAQ=";
+    hash = "sha256-0HV2xi2QXDeE20iJmUMSOpGvi7hAV7jxuph3SCdOPts=";
   };
 
   nativeBuildInputs = [
