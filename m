From: "purpole" <101905225+purpole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sccmhunter: 1.0.9 -> 1.0.10
Date: Tue, 24 Jun 2025 18:15:59 +0000
Message-ID: <419644.patch.e014cb68ccd5@nixpkgs.nixlore.dev>
In-Reply-To: <419644@nixpkgs.nixlore.dev>
References: <419644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419644/commits/e014cb68ccd512fde1de37a678607d98735cff38
X-GitHub-Login: purpole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/sccmhunter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/sccmhunter/package.nix b/pkgs/by-name/sc/sccmhunter/package.nix
index b47540c07f19..be7568e72786 100644
--- a/pkgs/by-name/sc/sccmhunter/package.nix
+++ b/pkgs/by-name/sc/sccmhunter/package.nix
@@ -5,14 +5,14 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "sccmhunter";
-  version = "1.0.9";
+  version = "1.0.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "garrettfoster13";
     repo = "sccmhunter";
     rev = "v${version}";
-    hash = "sha256-Db+kBLy2ejIKKjCskAE4arppk/sq9qQ3w1nCQmeLYhs=";
+    hash = "sha256-h7P+ry4J26Hm1s9U37t1EDWBaYRL32WA3sk8caA1edg=";
   };
 
   build-system = with python3Packages; [
