From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libusbp: 1.3.0 -> 1.3.1
Date: Sun, 13 Oct 2024 17:10:54 +0000
Message-ID: <348310.patch.20e065d13ee4@nixpkgs.nixlore.dev>
In-Reply-To: <348310@nixpkgs.nixlore.dev>
References: <348310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348310/commits/20e065d13ee42a46ae7937e1d475742643e60829
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libusbp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libusbp/package.nix b/pkgs/by-name/li/libusbp/package.nix
index 01d061fe0dcc..d1f1a2cc3b23 100644
--- a/pkgs/by-name/li/libusbp/package.nix
+++ b/pkgs/by-name/li/libusbp/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation(finalAttrs: {
   pname = "libusbp";
-  version = "1.3.0";
+  version = "1.3.1";
 
   src = fetchFromGitHub {
     owner = "pololu";
     repo = "libusbp";
     rev = finalAttrs.version;
-    hash = "sha256-60xpJ97GlqEcy2+pxGNGPfWDnbIFGoPXJijaErOBXQs=";
+    hash = "sha256-hFvQceUapzlD021KIOJbSXX7qv1IQMuEudRHYeCkbS8=";
   };
 
   outputs = [ "out" "dev" ];
