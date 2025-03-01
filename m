From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wangle: 2025.10.13.00 -> 2025.12.01.00
Date: Sat, 01 Mar 2025 12:25:52 +0000
Message-ID: <386075.patch.e1caca2c74b1@nixpkgs.nixlore.dev>
In-Reply-To: <386075@nixpkgs.nixlore.dev>
References: <386075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386075/commits/e1caca2c74b177cd2f374527652e7150247f9437
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wangle/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/wangle/package.nix b/pkgs/by-name/wa/wangle/package.nix
index baba9795b63a..a1a4851d3f4c 100644
--- a/pkgs/by-name/wa/wangle/package.nix
+++ b/pkgs/by-name/wa/wangle/package.nix
@@ -24,7 +24,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wangle";
-  version = "2025.10.13.00";
+  version = "2025.12.01.00";
 
   outputs = [
     "out"
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "facebook";
     repo = "wangle";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lptILtCaVeO8yXlIYHaATfJw6VyPxUJCx7nxfOZVIIc=";
+    hash = "sha256-089xiMJeb8pUNNgAe8CLQJudxvtUJz61w/h88C0CeCk=";
   };
 
   patches = [
