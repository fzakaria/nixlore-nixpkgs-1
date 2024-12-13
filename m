From: "Henri Rosten" <henri.rosten@unikie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vulnix: 1.10.1-unstable-2024-04-02 -> 1.10.2
Date: Fri, 13 Dec 2024 11:44:58 +0000
Message-ID: <364877.patch.ee4d933d36ad@nixpkgs.nixlore.dev>
In-Reply-To: <364877@nixpkgs.nixlore.dev>
References: <364877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364877/commits/ee4d933d36ad2adfb9f45f3abbd396b2f074a0e0
X-GitHub-Login: henrirosten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Henri Rosten <henri.rosten@unikie.com>
---
 pkgs/by-name/vu/vulnix/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vu/vulnix/package.nix b/pkgs/by-name/vu/vulnix/package.nix
index e124fffbbe07..23e9c13ed400 100644
--- a/pkgs/by-name/vu/vulnix/package.nix
+++ b/pkgs/by-name/vu/vulnix/package.nix
@@ -8,13 +8,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "vulnix";
-  version = "1.10.1-unstable-2024-04-02";
+  version = "1.10.2";
 
   src = fetchFromGitHub {
     owner = "nix-community";
     repo = "vulnix";
-    rev = "ebd8ea84553c0fd95bc3042584b495560821500f";
-    hash = "sha256-huC520cLPjcmnbh+qOamyVfiIJNrCUpwK+orEp+X2LQ=";
+    rev = "9abfc80da0b4135e982332e448a3969f3b28785b";
+    hash = "sha256-gSgAGN7LlciW4uY3VS49CbZ9WuRUcduJ5V7JesA8OVo=";
   };
 
   postPatch = ''
