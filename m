From: "Malo Bourgon" <mbourgon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codex: 0.1.2504251709 -> 0.1.2504301751
Date: Thu, 01 May 2025 17:51:00 +0000
Message-ID: <403374.patch.4af7bafdf07b@nixpkgs.nixlore.dev>
In-Reply-To: <403374@nixpkgs.nixlore.dev>
References: <403374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403374/commits/4af7bafdf07ba207ac2bd66c5ff220c3b2f6534d
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codex/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
index 1add11343ffa..59613e6e254e 100644
--- a/pkgs/by-name/co/codex/package.nix
+++ b/pkgs/by-name/co/codex/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "codex";
-  version = "0.1.2504251709"; # from codex-cli/package.json
+  version = "0.1.2504301751"; # from codex-cli/package.json
 
   src = fetchFromGitHub {
     owner = "openai";
     repo = "codex";
-    rev = "103093f79324482020490cb658cc1a696aece3bc";
-    hash = "sha256-GmMQi67HRanGKhiTKX8wgnpUbA1UwkPVe3siU4qC02Y=";
+    rev = "463a230991393c7b39f2543a9766e6133ef65393";
+    hash = "sha256-CSd5e6BsGEigENjPu6R6s+QhZRLQ2CTmI5XBI9mPkmA=";
   };
 
   pnpmWorkspaces = [ "@openai/codex" ];
