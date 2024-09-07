From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311: 3.11.9 -> 3.11.10
Date: Sat, 07 Sep 2024 04:04:19 +0000
Message-ID: <340252.patch.a161af2daadf@nixpkgs.nixlore.dev>
In-Reply-To: <340252@nixpkgs.nixlore.dev>
References: <340252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340252/commits/a161af2daadfd38583ee45ed4b200ca21617fb74
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.python.org/release/3.11.10/whatsnew/changelog.html
---
 pkgs/development/interpreters/python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index e87cd1cfcd3e..1e2d08d419f6 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -73,10 +73,10 @@ in {
     sourceVersion = {
       major = "3";
       minor = "11";
-      patch = "9";
+      patch = "10";
       suffix = "";
     };
-    hash = "sha256-mx6JZSP8UQaREmyGRAbZNgo9Hphqy9pZzaV7Wr2kW4c=";
+    hash = "sha256-B6Q1bpEpAOYaFcsJSaBsSgUBLiE+zWtOhND2equ+43I=";
     inherit (darwin) configd;
     inherit passthruFun;
   };
