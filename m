From: "D3vil0p3r" <crazysnob@live.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] Update pkgs/development/python-modules/pysqlite3/default.nix
Date: Mon, 01 Jan 2024 04:06:01 +0000
Message-ID: <278003.patch.987eec7dcacd@nixpkgs.nixlore.dev>
In-Reply-To: <278003@nixpkgs.nixlore.dev>
References: <278003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278003/commits/987eec7dcacdeb597a79b11f7f846bae3c976d86
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/pysqlite3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pysqlite3/default.nix b/pkgs/development/python-modules/pysqlite3/default.nix
index 16e9e82c607b..6942d6502824 100644
--- a/pkgs/development/python-modules/pysqlite3/default.nix
+++ b/pkgs/development/python-modules/pysqlite3/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "coleifer";
     repo = "pysqlite3";
-    rev = "${version}";
+    rev = version;
     hash = "sha256-Ik//afKc7v1iBRGwOZrQbbMsHmdH5FptS9EAldhKRmk=";
   };
 
