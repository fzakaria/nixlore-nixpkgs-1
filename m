From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quartoMinimal: 1.6.33 -> 1.6.37
Date: Tue, 26 Nov 2024 05:11:51 +0000
Message-ID: <359189.patch.968bc243d3ed@nixpkgs.nixlore.dev>
In-Reply-To: <359189@nixpkgs.nixlore.dev>
References: <359189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359189/commits/968bc243d3ed0a499a3b6ac169633797c0ce3315
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/quarto/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/quarto/default.nix b/pkgs/development/libraries/quarto/default.nix
index acdb76cc52b2..6bd5789f50f8 100644
--- a/pkgs/development/libraries/quarto/default.nix
+++ b/pkgs/development/libraries/quarto/default.nix
@@ -19,11 +19,11 @@
 
 stdenv.mkDerivation (final: {
   pname = "quarto";
-  version = "1.6.33";
+  version = "1.6.37";
 
   src = fetchurl {
     url = "https://github.com/quarto-dev/quarto-cli/releases/download/v${final.version}/quarto-${final.version}-linux-amd64.tar.gz";
-    hash = "sha256-0qCQswtBC8R1Q7pHLhJtqCncllqgXo1t9pG97VwCtAI=";
+    hash = "sha256-KCYpDayVa6TstnUeytTYgH739ybTduuxD9AigNq/3rA=";
   };
 
   patches = [
