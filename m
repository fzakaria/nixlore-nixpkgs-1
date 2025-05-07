From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] postgresql_13: 13.20 -> 13.21
Date: Wed, 07 May 2025 18:39:10 +0000
Message-ID: <405012.patch.93b8c541101e@nixpkgs.nixlore.dev>
In-Reply-To: <405012@nixpkgs.nixlore.dev>
References: <405012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405012/commits/93b8c541101e426a9e0a3a0e5c557452e170bf26
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0552a5b5a99c18a350e0149528a5f35e78eeca76)
---
 pkgs/servers/sql/postgresql/13.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/13.nix b/pkgs/servers/sql/postgresql/13.nix
index 86a5d5156421..45a38d9ff765 100644
--- a/pkgs/servers/sql/postgresql/13.nix
+++ b/pkgs/servers/sql/postgresql/13.nix
@@ -1,7 +1,7 @@
 import ./generic.nix {
-  version = "13.20";
-  rev = "refs/tags/REL_13_20";
-  hash = "sha256-GkDtzqwjMJipvr0wykM9Z5Tb0R7WgJA/PGPTVUXxf7Q=";
+  version = "13.21";
+  rev = "refs/tags/REL_13_21";
+  hash = "sha256-je3nC8zymK9pIISWSv/hMNeloYuiB7ulLinWFzqAWFc=";
   muslPatches = {
     disable-test-collate-icu-utf8 = {
       url = "https://git.alpinelinux.org/aports/plain/main/postgresql13/disable-test-collate.icu.utf8.patch?id=69faa146ec9fff3b981511068f17f9e629d4688b";
