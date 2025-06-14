From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313: 3.13.4 -> 3.13.5
Date: Sat, 14 Jun 2025 07:52:52 +0000
Message-ID: <416629.patch.ef75aca7a0a9@nixpkgs.nixlore.dev>
In-Reply-To: <416629@nixpkgs.nixlore.dev>
References: <416629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416629/commits/ef75aca7a0a99ea7ac8edf1fa062373af7e2d55d
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.python.org/release/3.13.5/whatsnew/changelog.html
(cherry picked from commit 70b32c168d054a88348bdcafe22e717745c0b77d)
---
 pkgs/development/interpreters/python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index c4e40d499279..15a24044c779 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -80,10 +80,10 @@
       sourceVersion = {
         major = "3";
         minor = "13";
-        patch = "4";
+        patch = "5";
         suffix = "";
       };
-      hash = "sha256-J7FaeXViopcdzj/+MbshYELOC5lbOddozxX3hMx1c2U=";
+      hash = "sha256-k+WD8kNFTm6eRYjKLCZiIGrZYWWYYyd6/NuWgBZH1kA=";
       inherit passthruFun;
     };
 
