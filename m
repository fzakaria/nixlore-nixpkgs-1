From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins.glow: 0-unstable-2025-04-14 -> 0-unstable-2025-04-15
Date: Wed, 23 Apr 2025 04:24:29 +0000
Message-ID: <401022.patch.7fa68396e422@nixpkgs.nixlore.dev>
In-Reply-To: <401022@nixpkgs.nixlore.dev>
References: <401022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401022/commits/7fa68396e422e593f9c5833de2b3c6df2686dac6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yazi/plugins/glow/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/glow/default.nix b/pkgs/by-name/ya/yazi/plugins/glow/default.nix
index d7755ae98fd1..6a5dc9df47af 100644
--- a/pkgs/by-name/ya/yazi/plugins/glow/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/glow/default.nix
@@ -5,12 +5,12 @@
 }:
 mkYaziPlugin {
   pname = "glow.yazi";
-  version = "0-unstable-2025-04-14";
+  version = "0-unstable-2025-04-15";
 
   src = fetchFromGitHub {
     owner = "Reledia";
     repo = "glow.yazi";
-    rev = "a1711f10e815f7f7b6e529e0814342b8518d9ee6";
+    rev = "2da96e3ffd9cd9d4dd53e0b2636f83ff69fe9af0";
     hash = "sha256-4krck4U/KWmnl32HWRsblYW/biuqzDPysrEn76buRck=";
   };
 
