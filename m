From: =?utf-8?q?Marco_K=C3=B6pcke?= <marco.koepcke@tudock.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] jetbrains.plugins.test: Also test bin/src packages explicitly
Date: Sat, 03 May 2025 19:55:19 +0000
Message-ID: <403994.patch.a38346938f74@nixpkgs.nixlore.dev>
In-Reply-To: <403994@nixpkgs.nixlore.dev>
References: <403994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403994/commits/a38346938f744cc9aaf099da0389fbbd7431453d
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/plugins/tests.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/plugins/tests.nix b/pkgs/applications/editors/jetbrains/plugins/tests.nix
index 0525031d0211..bb182e599cac 100644
--- a/pkgs/applications/editors/jetbrains/plugins/tests.nix
+++ b/pkgs/applications/editors/jetbrains/plugins/tests.nix
@@ -24,11 +24,13 @@ let
         dataspell
         gateway
         goland
-        idea-community
+        idea-community-src
+        idea-community-bin
         idea-ultimate
         mps
         phpstorm
-        pycharm-community
+        pycharm-community-src
+        pycharm-community-bin
         pycharm-professional
         rider
         ruby-mine
