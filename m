From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] infra-arcana: 22.1.0 -> 23.0.0
Date: Fri, 23 May 2025 13:15:22 +0000
Message-ID: <410162.patch.781a87653e8f@nixpkgs.nixlore.dev>
In-Reply-To: <410162@nixpkgs.nixlore.dev>
References: <410162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410162/commits/781a87653e8f479cc02a4c5b6a6128c14b1ba61f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/infra-arcana/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/infra-arcana/package.nix b/pkgs/by-name/in/infra-arcana/package.nix
index bbe5e0f262b9..d9acf1781162 100644
--- a/pkgs/by-name/in/infra-arcana/package.nix
+++ b/pkgs/by-name/in/infra-arcana/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "infra-arcana";
-  version = "22.1.0";
+  version = "23.0.0";
 
   src = fetchFromGitLab {
     owner = "martin-tornqvist";
     repo = "ia";
     rev = "v${version}";
-    hash = "sha256-MI+wH0+1f41JYXT2hzDs3RrrR3eTfOzgtCa5T6m8oQc=";
+    hash = "sha256-b7YRhoQa298fcP4cXlWhLXajjL0M3Mk4Kbb81iH6s5w=";
   };
 
   nativeBuildInputs = [
