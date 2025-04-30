From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins.yatline: 0-unstable-2025-04-11 -> 0-unstable-2025-04-22
Date: Wed, 30 Apr 2025 21:45:17 +0000
Message-ID: <403158.patch.8bcc2256c01d@nixpkgs.nixlore.dev>
In-Reply-To: <403158@nixpkgs.nixlore.dev>
References: <403158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403158/commits/8bcc2256c01d0ba090cc96a72bafb7f1ddd02705
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yazi/plugins/yatline/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/yatline/default.nix b/pkgs/by-name/ya/yazi/plugins/yatline/default.nix
index 59368312f9f0..372e58d51d73 100644
--- a/pkgs/by-name/ya/yazi/plugins/yatline/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/yatline/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "yatline.yazi";
-  version = "0-unstable-2025-04-11";
+  version = "0-unstable-2025-04-22";
 
   src = fetchFromGitHub {
     owner = "imsi32";
     repo = "yatline.yazi";
-    rev = "90e0284b22f922e7e024c403e7e596359e3aa2a0";
-    hash = "sha256-99HcvxylfPf5MlAnDOi/eg3C1XwzKnGz/vmMTBnSm/o=";
+    rev = "2ecf715d33866e5f8a63af25f6a242821746ddb7";
+    hash = "sha256-l4IrdALlgKd1USxE2+bD0Lkw3DgBoQDBxgxevrFhytU=";
   };
 
   meta = {
