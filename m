From: "purpole" <101905225+purpole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sccmhunter: 1.0.8 -> 1.0.9
Date: Thu, 03 Apr 2025 17:15:02 +0000
Message-ID: <395798.patch.978b080f7579@nixpkgs.nixlore.dev>
In-Reply-To: <395798@nixpkgs.nixlore.dev>
References: <395798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395798/commits/978b080f7579b7cdfcc888f155f9286194d67cb4
X-GitHub-Login: purpole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/sccmhunter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/sccmhunter/package.nix b/pkgs/by-name/sc/sccmhunter/package.nix
index fd2fefbae28e..b47540c07f19 100644
--- a/pkgs/by-name/sc/sccmhunter/package.nix
+++ b/pkgs/by-name/sc/sccmhunter/package.nix
@@ -5,14 +5,14 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "sccmhunter";
-  version = "1.0.8";
+  version = "1.0.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "garrettfoster13";
     repo = "sccmhunter";
-    rev = "v.1.0.8";
-    hash = "sha256-WCrC9YdiTx1qwsnylFK/6pjdwErimjcsJ0gSHegvkzo=";
+    rev = "v${version}";
+    hash = "sha256-Db+kBLy2ejIKKjCskAE4arppk/sq9qQ3w1nCQmeLYhs=";
   };
 
   build-system = with python3Packages; [
