From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pkgs/top-level/config.nix: remove some unneded lines
Date: Sun, 02 Jun 2024 13:40:58 +0000
Message-ID: <316668.patch.27b01599c56d@nixpkgs.nixlore.dev>
In-Reply-To: <316668@nixpkgs.nixlore.dev>
References: <316668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316668/commits/27b01599c56d8954decb41e4a80753ee61a2fc15
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/config.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index 4f6ae95b23f6..9b2ae12f595b 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -150,8 +150,6 @@ let
     };
 
     cudaSupport = mkMassRebuild {
-      type = types.bool;
-      default = false;
       feature = "build packages with CUDA support by default";
     };
 
@@ -184,8 +182,6 @@ let
     };
 
     rocmSupport = mkMassRebuild {
-      type = types.bool;
-      default = false;
       feature = "build packages with ROCm support by default";
     };
 
