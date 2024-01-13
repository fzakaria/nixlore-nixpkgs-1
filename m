From: "ThyMYthOS" <ThyMYthOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] fastnetmon-advanced: 2.0.353 -> 2.0.356 (#278685)
Date: Sat, 13 Jan 2024 20:04:00 +0000
Message-ID: <280803.patch.78d984110fe6@nixpkgs.nixlore.dev>
In-Reply-To: <280803@nixpkgs.nixlore.dev>
References: <280803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280803/commits/78d984110fe623f3a8322780ea64df266c67a902
X-GitHub-Login: ThyMYthOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e2505c88ae8d7ca3786b9342bbc7eff6a1df6afa)

Co-authored-by: Yureka <yuka@yuka.dev>
---
 pkgs/servers/fastnetmon-advanced/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/fastnetmon-advanced/default.nix b/pkgs/servers/fastnetmon-advanced/default.nix
index 0a06d7b17c3f..33a86a702e06 100644
--- a/pkgs/servers/fastnetmon-advanced/default.nix
+++ b/pkgs/servers/fastnetmon-advanced/default.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation rec {
   pname = "fastnetmon-advanced";
-  version = "2.0.353";
+  version = "2.0.356";
 
   src = fetchurl {
     url = "https://repo.fastnetmon.com/fastnetmon_ubuntu_jammy/pool/fastnetmon/f/fastnetmon/fastnetmon_${version}_amd64.deb";
-    hash = "sha256-EkZlQL/rb5x+6apV0nZ4Ay6hUEPifPCZF6CQaxKSWuM=";
+    hash = "sha256-M89joml07KoiarET2Z2oR26draITLBd4kHIz0VNzTKM=";
   };
 
   nativeBuildInputs = [
