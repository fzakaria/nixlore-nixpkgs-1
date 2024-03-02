From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nextcloud27: 27.1.6 -> 27.1.7
Date: Sat, 02 Mar 2024 06:22:53 +0000
Message-ID: <292733.patch.8d8d96eeb421@nixpkgs.nixlore.dev>
In-Reply-To: <292733@nixpkgs.nixlore.dev>
References: <292733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292733/commits/8d8d96eeb4219c53ee2c5a06ba126ab7899d718e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://nextcloud.com/changelog/#27-1-7
(cherry picked from commit 78117fb6945836ee27d82669f4b2ad810b9b2a0e)
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index de6052d3d66b..54f40a4a6af2 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -61,8 +61,8 @@ in {
   };
 
   nextcloud27 = generic {
-    version = "27.1.6";
-    hash = "sha256-rntyt/xSWsSXmMLeaml6TP8ls0ly1p1GmVmIXTNRvvo=";
+    version = "27.1.7";
+    hash = "sha256-hEPi0bsojcQU+q0Kb+/i41uznt0359pcXzTexsDdG+s=";
     packages = nextcloud27Packages;
   };
 
