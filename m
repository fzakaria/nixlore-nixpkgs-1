From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openttd-nml: 0.7.6 -> 0.8.0
Date: Sun, 29 Jun 2025 23:49:01 +0000
Message-ID: <421140.patch.96c0495e39e8@nixpkgs.nixlore.dev>
In-Reply-To: <421140@nixpkgs.nixlore.dev>
References: <421140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421140/commits/96c0495e39e8637e88218c57841ed3927377fa8a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/openttd/nml.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/openttd/nml.nix b/pkgs/games/openttd/nml.nix
index 678a5b2f24a9..77e0ee18a6bd 100644
--- a/pkgs/games/openttd/nml.nix
+++ b/pkgs/games/openttd/nml.nix
@@ -6,19 +6,18 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "openttd-nml";
-  version = "0.7.6";
+  version = "0.8.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "OpenTTD";
     repo = "nml";
     tag = version;
-    hash = "sha256-jAvzfmv8iLs4jb/rzRswiAPHZpx20hjfbG/NY4HGcF0=";
+    hash = "sha256-LZhkyYTtolB9/1ZvwYa+TJJRBIifyuqlMawK7vhPV0k=";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
     pillow
-    ply
   ];
 
   meta = with lib; {
