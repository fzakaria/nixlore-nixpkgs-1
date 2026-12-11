From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wvkbd: 0.21 -> 0.21.1
Date: Fri, 11 Dec 2026 12:31:00 +0000
Message-ID: <600771.patch.25d34a4b08bf@nixpkgs.nixlore.dev>
In-Reply-To: <600771@nixpkgs.nixlore.dev>
References: <600771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600771/commits/25d34a4b08bf9a60e7be66d3ec87332aa4584483
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wv/wvkbd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wv/wvkbd/package.nix b/pkgs/by-name/wv/wvkbd/package.nix
index 99abc16a7709..b5eafd080900 100644
--- a/pkgs/by-name/wv/wvkbd/package.nix
+++ b/pkgs/by-name/wv/wvkbd/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wvkbd";
-  version = "0.21";
+  version = "0.21.1";
 
   src = fetchFromGitHub {
     owner = "jjsullivan5196";
     repo = "wvkbd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-o186ow9kGTwWmmiAuTmC2t9fAiDbvKkYimZwzDGp/xE=";
+    hash = "sha256-eQ5jZoQHESjLx2gyWktYnvgMgqBT8kM3XvtGBRDy0P8=";
   };
 
   nativeBuildInputs = [
