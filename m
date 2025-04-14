From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins.glow: 0-unstable-2025-02-22 -> 0-unstable-2025-04-14
Date: Mon, 14 Apr 2025 20:10:22 +0000
Message-ID: <398659.patch.95038a373878@nixpkgs.nixlore.dev>
In-Reply-To: <398659@nixpkgs.nixlore.dev>
References: <398659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398659/commits/95038a373878170d36d4669e94d80d84161daa4d
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yazi/plugins/glow/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/glow/default.nix b/pkgs/by-name/ya/yazi/plugins/glow/default.nix
index aa28f4825e36..d7755ae98fd1 100644
--- a/pkgs/by-name/ya/yazi/plugins/glow/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/glow/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "glow.yazi";
-  version = "0-unstable-2025-02-22";
+  version = "0-unstable-2025-04-14";
 
   src = fetchFromGitHub {
     owner = "Reledia";
     repo = "glow.yazi";
-    rev = "c76bf4fb612079480d305fe6fe570bddfe4f99d3";
-    hash = "sha256-DPud1Mfagl2z490f5L69ZPnZmVCa0ROXtFeDbEegBBU=";
+    rev = "a1711f10e815f7f7b6e529e0814342b8518d9ee6";
+    hash = "sha256-4krck4U/KWmnl32HWRsblYW/biuqzDPysrEn76buRck=";
   };
 
   meta = {
