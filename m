From: "huantian" <davidtianli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unityhub: fix unity 6 editor vulkan backend
Date: Mon, 03 Mar 2025 19:35:42 +0000
Message-ID: <386815.patch.26aa4aaf60de@nixpkgs.nixlore.dev>
In-Reply-To: <386815@nixpkgs.nixlore.dev>
References: <386815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386815/commits/26aa4aaf60dee56e4347c3b0376722067d50460c
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/unityhub/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/unityhub/default.nix b/pkgs/development/tools/unityhub/default.nix
index 67b7b2c52f14..d4139e8fcfe7 100644
--- a/pkgs/development/tools/unityhub/default.nix
+++ b/pkgs/development/tools/unityhub/default.nix
@@ -109,6 +109,7 @@ stdenv.mkDerivation rec {
 
         # Unity Editor 6000 specific dependencies
         harfbuzz
+        vulkan-loader
       ]
       ++ extraLibs pkgs;
   };
