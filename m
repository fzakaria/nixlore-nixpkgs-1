From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] clockenstein: 2.0.6 -> 2.0.8
Date: Sat, 12 Dec 2026 15:42:12 +0000
Message-ID: <601406.patch.55e60a5e86b9@nixpkgs.nixlore.dev>
In-Reply-To: <601406@nixpkgs.nixlore.dev>
References: <601406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601406/commits/55e60a5e86b94a8d52127a9abf93fddd68f3f2e6
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/xapp-project/clockenstein/compare/2.0.6...2.0.8
---
 pkgs/by-name/cl/clockenstein/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clockenstein/package.nix b/pkgs/by-name/cl/clockenstein/package.nix
index 13d416e12770..a4214c12739d 100644
--- a/pkgs/by-name/cl/clockenstein/package.nix
+++ b/pkgs/by-name/cl/clockenstein/package.nix
@@ -42,13 +42,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "clockenstein";
-  version = "2.0.6";
+  version = "2.0.8";
 
   src = fetchFromGitHub {
     owner = "xapp-project";
     repo = "clockenstein";
     tag = finalAttrs.version;
-    hash = "sha256-0GVIWLWZvE5w/HMAdYpkt0/lcUig61DwffvbySvvOgQ=";
+    hash = "sha256-9mW6LvmD+V9GVdSnOaKYVT3tu6Fq+/MOR992lEUR0WQ=";
   };
 
   strictDeps = true;
