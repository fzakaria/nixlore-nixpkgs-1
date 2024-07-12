From: "Drewry Pope" <drewrypope@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] 311
Date: Fri, 12 Jul 2024 05:43:15 +0000
Message-ID: <326475.patch.5920bac1081d@nixpkgs.nixlore.dev>
In-Reply-To: <326475@nixpkgs.nixlore.dev>
References: <326475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326475/commits/5920bac1081d19a49c7dce6b3b0b732254fbfd74
X-GitHub-Login: dezren39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/bitwarden-menu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/bitwarden-menu/default.nix b/pkgs/applications/misc/bitwarden-menu/default.nix
index bfb1d646a919..8c8f8508f2c0 100644
--- a/pkgs/applications/misc/bitwarden-menu/default.nix
+++ b/pkgs/applications/misc/bitwarden-menu/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonApplication
-, python3Packages
+, python311Packages
 , fetchPypi
 , pynput
 , xdg-base-dirs
@@ -17,7 +17,7 @@ buildPythonApplication rec {
     hash = "sha256-tuIolWvQ/vKSJr6oUTL7ZLPgdkYsIZods5yQNNfWbWY=";
   };
 
-  nativeBuildInputs = with python3Packages; [
+  nativeBuildInputs = with python311Packages; [
     hatch-vcs
     hatchling
   ];
