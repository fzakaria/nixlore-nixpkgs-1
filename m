From: "Wulfsta" <wulfstawulfsta@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gerbolyze: 3.1.8 -> 3.1.9
Date: Sat, 06 Jul 2024 04:05:40 +0000
Message-ID: <324953.patch.01c1caa8a7f8@nixpkgs.nixlore.dev>
In-Reply-To: <324953@nixpkgs.nixlore.dev>
References: <324953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324953/commits/01c1caa8a7f86b596f983ba55a8ff13c86bed575
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gerbolyze/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gerbolyze/package.nix b/pkgs/by-name/ge/gerbolyze/package.nix
index cdd489da8b5f..963f578dfe51 100644
--- a/pkgs/by-name/ge/gerbolyze/package.nix
+++ b/pkgs/by-name/ge/gerbolyze/package.nix
@@ -7,12 +7,12 @@
 }:
 
 let
-  version = "3.1.8";
+  version = "3.1.9";
   src = fetchFromGitHub {
     owner = "jaseg";
     repo = "gerbolyze";
     rev = "v${version}";
-    hash = "sha256-uF06aU9zT7LjYHreQ8aFQKn/wAesS31LvzHBgD50LfQ=";
+    hash = "sha256-bisLln3Y239HuJt0MkrCU+6vLLbEDxfTjEJMkcbE/wE=";
     fetchSubmodules = true;
   };
 
