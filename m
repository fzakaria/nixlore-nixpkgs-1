From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] postgresql_13: 13.18 -> 13.20
Date: Fri, 21 Feb 2025 14:10:32 +0000
Message-ID: <383948.patch.59af478e1af4@nixpkgs.nixlore.dev>
In-Reply-To: <383948@nixpkgs.nixlore.dev>
References: <383948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383948/commits/59af478e1af485f8af3d2f534eb7bba2443df15d
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog:
https://www.postgresql.org/about/news/postgresql-173-167-1511-1416-and-1319-released-3015/
https://www.postgresql.org/about/news/out-of-cycle-release-scheduled-for-february-20-2025-3016/

Co-authored-by: Wolfgang Walther <walther@technowledgy.de>
(cherry picked from commit 8e25714eeec98b1cdacb32a4b0df438400ef6b21)
---
 pkgs/servers/sql/postgresql/13.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/13.nix b/pkgs/servers/sql/postgresql/13.nix
index b2a189592310..8f1493c6c366 100644
--- a/pkgs/servers/sql/postgresql/13.nix
+++ b/pkgs/servers/sql/postgresql/13.nix
@@ -1,7 +1,8 @@
 import ./generic.nix {
-  version = "13.18";
-  rev = "ref/tags/REL_13_18";
-  hash = "sha256-Lw8rd6MAvKZ7/Y1a0ccauL7K6lHxsp5huK4QFun9wcc=";
+  version = "13.20";
+  # "Stamp 13.20"
+  rev = "c8f198c3acb59ed858b5b9b88b4fbc55cece544e";
+  hash = "sha256-GkDtzqwjMJipvr0wykM9Z5Tb0R7WgJA/PGPTVUXxf7Q=";
   muslPatches = {
     disable-test-collate-icu-utf8 = {
       url = "https://git.alpinelinux.org/aports/plain/main/postgresql13/disable-test-collate.icu.utf8.patch?id=69faa146ec9fff3b981511068f17f9e629d4688b";
