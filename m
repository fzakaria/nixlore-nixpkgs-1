From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] volatility3: 2.11.0 -> 2.26.0
Date: Mon, 19 May 2025 08:12:47 +0000
Message-ID: <408642.patch.473ba07f35dc@nixpkgs.nixlore.dev>
In-Reply-To: <408642@nixpkgs.nixlore.dev>
References: <408642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408642/commits/473ba07f35dc70bc99e7f73a1f8ca76abda0a95a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/volatility3/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vo/volatility3/package.nix b/pkgs/by-name/vo/volatility3/package.nix
index db747b0fc29f..aa64c2923a3a 100644
--- a/pkgs/by-name/vo/volatility3/package.nix
+++ b/pkgs/by-name/vo/volatility3/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "volatility3";
-  version = "2.11.0";
+  version = "2.26.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "volatilityfoundation";
     repo = "volatility3";
     tag = "v${version}";
-    hash = "sha256-X2cTZaEUQm7bE0k2ve4vKj0k1N6zeLXfDzhWm32diVY=";
+    hash = "sha256-O12w1NM2Hdp3UeeHpvibYfqLlXdQ+baqWX1qrr6SxSE=";
   };
 
   build-system = with python3.pkgs; [
@@ -42,7 +42,7 @@ python3.pkgs.buildPythonApplication rec {
   meta = with lib; {
     description = "Volatile memory extraction frameworks";
     homepage = "https://www.volatilityfoundation.org/";
-    changelog = "https://github.com/volatilityfoundation/volatility3/releases/tag/v${version}";
+    changelog = "https://github.com/volatilityfoundation/volatility3/releases/tag/${src.tag}";
     license = {
       # Volatility Software License 1.0
       free = false;
