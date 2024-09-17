From: "Saturn745" <gitcommits.8lvon@passinbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbird: 0.29.2 -> 0.29.3
Date: Tue, 17 Sep 2024 13:41:53 +0000
Message-ID: <342545.patch.6a18c7b9b71f@nixpkgs.nixlore.dev>
In-Reply-To: <342545@nixpkgs.nixlore.dev>
References: <342545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342545/commits/6a18c7b9b71f51dce12d445b7b20d6f328354af0
X-GitHub-Login: Saturn745
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/netbird/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/netbird/default.nix b/pkgs/tools/networking/netbird/default.nix
index 85e8d7e725e8..ea111db6d89e 100644
--- a/pkgs/tools/networking/netbird/default.nix
+++ b/pkgs/tools/networking/netbird/default.nix
@@ -31,13 +31,13 @@ let
 in
 buildGo123Module rec {
   pname = "netbird";
-  version = "0.29.2";
+  version = "0.29.3";
 
   src = fetchFromGitHub {
     owner = "netbirdio";
     repo = "netbird";
     rev = "v${version}";
-    hash = "sha256-/KKnrxWguPfUysKIUdxYMTrceD6EgdAYQ6QsOjBMKpA";
+    hash = "sha256-0KLx3kxXGriKZqyvcLRoz8y4y729ZQVuOKDkm8p2te4=";
   };
 
   vendorHash = "sha256-CD34U+Z8bUKN0Z4nxIVC+mYDp71Q8q1bmUypRDGgb3U=";
