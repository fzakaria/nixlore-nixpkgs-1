From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bees: 0.10 -> 0.11
Date: Thu, 26 Jun 2025 12:58:54 +0000
Message-ID: <420226.patch.9d3ecb450939@nixpkgs.nixlore.dev>
In-Reply-To: <420226@nixpkgs.nixlore.dev>
References: <420226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420226/commits/9d3ecb45093987f10d7b25a4b3ac7500d4207171
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bees/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/be/bees/package.nix b/pkgs/by-name/be/bees/package.nix
index 8bff2ce41d70..a2061bd6ccba 100644
--- a/pkgs/by-name/be/bees/package.nix
+++ b/pkgs/by-name/be/bees/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation rec {
   pname = "bees";
-  version = "0.10";
+  version = "0.11";
 
   src = fetchFromGitHub {
     owner = "Zygo";
     repo = "bees";
     rev = "v${version}";
-    hash = "sha256-f3P3BEd8uO6QOZ1/2hBzdcuOSggYvHxW3g9pGftKO8g=";
+    hash = "sha256-qaiRWRd9+ElJ40QGOS3AxT2NvF3phQCyPnVz6RfTt8c=";
   };
 
   buildInputs = [
