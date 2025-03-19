From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exploitdb: 2024-11-26 -> 2025-03-19
Date: Wed, 19 Mar 2025 12:45:22 +0000
Message-ID: <391274.patch.4e5e735b48ce@nixpkgs.nixlore.dev>
In-Reply-To: <391274@nixpkgs.nixlore.dev>
References: <391274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391274/commits/4e5e735b48ce73feaa7d24956928e0074dd588a6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exploitdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exploitdb/package.nix b/pkgs/by-name/ex/exploitdb/package.nix
index 7be657f58d96..ad54faaaabb1 100644
--- a/pkgs/by-name/ex/exploitdb/package.nix
+++ b/pkgs/by-name/ex/exploitdb/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "exploitdb";
-  version = "2024-11-26";
+  version = "2025-03-19";
 
   src = fetchFromGitLab {
     owner = "exploit-database";
     repo = "exploitdb";
     rev = "refs/tags/${version}";
-    hash = "sha256-o95B9zqKGlI1zpknw1yXhiaPIos3DoMCQXmSranf83c=";
+    hash = "sha256-KfSLrd5yzzs4s1rZUOOVV4fF6EhtbRAQuxO0+Yvzvkk=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
