From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/19] mint-l-icons: 1.8.6 -> 1.8.7
Date: Sat, 12 Dec 2026 15:42:02 +0000
Message-ID: <601406.patch.e53169d8d5b7@nixpkgs.nixlore.dev>
In-Reply-To: <601406@nixpkgs.nixlore.dev>
References: <601406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601406/commits/e53169d8d5b71e8da65810dcb72786f109514093
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/mint-l-icons/compare/9d3ea71d980fc9744c85c5e5b2dcb10bedbe0fc3...c06125642fcd2286fa3c08c8576e9c12a045a4cf
---
 pkgs/by-name/mi/mint-l-icons/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mint-l-icons/package.nix b/pkgs/by-name/mi/mint-l-icons/package.nix
index 66c880f6e63d..3f83556f9ad6 100644
--- a/pkgs/by-name/mi/mint-l-icons/package.nix
+++ b/pkgs/by-name/mi/mint-l-icons/package.nix
@@ -10,14 +10,14 @@
 
 stdenvNoCC.mkDerivation {
   pname = "mint-l-icons";
-  version = "1.8.6";
+  version = "1.8.7";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "mint-l-icons";
     # They don't really do tags, this is just a named commit.
-    rev = "9d3ea71d980fc9744c85c5e5b2dcb10bedbe0fc3";
-    hash = "sha256-6XbuDv/wp6JuL0eVpSbLWCtrVQWQlc137tO4wsP570M=";
+    rev = "c06125642fcd2286fa3c08c8576e9c12a045a4cf";
+    hash = "sha256-B8a2on5KdKJDa83Olo9co1JddglziYaEDF3T2HcVCJw=";
   };
 
   propagatedBuildInputs = [
