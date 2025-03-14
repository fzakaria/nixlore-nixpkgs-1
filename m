From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sol2: 3.3.1 -> 3.5.0
Date: Fri, 14 Mar 2025 12:49:46 +0000
Message-ID: <389804.patch.a873732c1064@nixpkgs.nixlore.dev>
In-Reply-To: <389804@nixpkgs.nixlore.dev>
References: <389804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389804/commits/a873732c1064cf05627faf7a06529e7e96bc12c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sol2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/sol2/package.nix b/pkgs/by-name/so/sol2/package.nix
index dc8decfef062..39db15ee2354 100644
--- a/pkgs/by-name/so/sol2/package.nix
+++ b/pkgs/by-name/so/sol2/package.nix
@@ -7,12 +7,12 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "sol2";
-  version = "3.3.1";
+  version = "3.5.0";
   src = fetchFromGitHub {
     owner = "ThePhD";
     repo = "sol2";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-7QHZRudxq3hdsfEAYKKJydc4rv6lyN6UIt/2Zmaejx8=";
+    hash = "sha256-bW6HD9WLOWizli6LnrkFZKxiT8IdN0QESlok+xCFz1w=";
   };
 
   nativeBuildInputs = [
