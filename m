From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] postgresql_14: 14.15 -> 14.17
Date: Fri, 21 Feb 2025 14:10:33 +0000
Message-ID: <383948.patch.9d178e532eb6@nixpkgs.nixlore.dev>
In-Reply-To: <383948@nixpkgs.nixlore.dev>
References: <383948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383948/commits/9d178e532eb69255382c8d140d9f379d16eb5d74
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog:
https://www.postgresql.org/about/news/postgresql-173-167-1511-1416-and-1319-released-3015/
https://www.postgresql.org/about/news/out-of-cycle-release-scheduled-for-february-20-2025-3016/

Co-authored-by: Wolfgang Walther <walther@technowledgy.de>
(cherry picked from commit 903de708a8d4221119e6f2faa2bcab8ed7ff7615)
---
 pkgs/servers/sql/postgresql/14.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/14.nix b/pkgs/servers/sql/postgresql/14.nix
index cf4141008ffc..bee593a35fd2 100644
--- a/pkgs/servers/sql/postgresql/14.nix
+++ b/pkgs/servers/sql/postgresql/14.nix
@@ -1,7 +1,8 @@
 import ./generic.nix {
-  version = "14.15";
-  rev = "ref/tags/REL_14_15";
-  hash = "sha256-slb6UiJyIzDaNS782/ZDVztBw4B4qTY6OuEWI+HZ+Ds=";
+  version = "14.17";
+  # "Stamp 14.17"
+  rev = "e5cabe28006995d90cc9ebc613dad072c44c7f4a";
+  hash = "sha256-BvmfxHHTcxRkWZoawvHanQeAuqHnQIh77RQjxPo5fuI=";
   muslPatches = {
     disable-test-collate-icu-utf8 = {
       url = "https://git.alpinelinux.org/aports/plain/main/postgresql14/disable-test-collate.icu.utf8.patch?id=56999e6d0265ceff5c5239f85fdd33e146f06cb7";
