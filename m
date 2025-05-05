From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hax11: 0-unstable-2024-06-24 -> 0-unstable-2025-04-29
Date: Mon, 05 May 2025 11:33:45 +0000
Message-ID: <404345.patch.0d46ad931479@nixpkgs.nixlore.dev>
In-Reply-To: <404345@nixpkgs.nixlore.dev>
References: <404345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404345/commits/0d46ad931479bafb6397dbbfa792a3b64234e29a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hax11/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ha/hax11/package.nix b/pkgs/by-name/ha/hax11/package.nix
index 5384bf28ee3a..44b9839975dc 100644
--- a/pkgs/by-name/ha/hax11/package.nix
+++ b/pkgs/by-name/ha/hax11/package.nix
@@ -10,13 +10,13 @@
 
 multiStdenv.mkDerivation (finalAttrs: {
   pname = "hax11";
-  version = "0-unstable-2024-06-24";
+  version = "0-unstable-2025-04-29";
 
   src = fetchFromGitHub {
     owner = "CyberShadow";
     repo = "hax11";
-    rev = "ef955862d7221d7714eafb33e28299eb758f4462";
-    hash = "sha256-ND3N1oMUjmDkF7btcFucDxKxxANL9IKf08/6Kt6LX9o=";
+    rev = "d82bf3ba655c1a823b77a9a47f30657c9a32c1fe";
+    hash = "sha256-Ykl/RdGRHmM+xko5a9tR2G1yFaY/Xq+BEoeXaLd39RQ=";
   };
 
   outputs = [
