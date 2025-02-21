From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] postgresql_15: 15.10 -> 15.12
Date: Fri, 21 Feb 2025 14:10:34 +0000
Message-ID: <383948.patch.6461e8724ce5@nixpkgs.nixlore.dev>
In-Reply-To: <383948@nixpkgs.nixlore.dev>
References: <383948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383948/commits/6461e8724ce55566e38113a534b295bee8e263ae
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog:
https://www.postgresql.org/about/news/postgresql-173-167-1511-1416-and-1319-released-3015/
https://www.postgresql.org/about/news/out-of-cycle-release-scheduled-for-february-20-2025-3016/

Co-authored-by: Wolfgang Walther <walther@technowledgy.de>
(cherry picked from commit e9a5ab86073f5ba26d5828b4cbd3e0841b30c2f5)
---
 pkgs/servers/sql/postgresql/15.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/15.nix b/pkgs/servers/sql/postgresql/15.nix
index 3b654c8fee95..c9d7f2f22a2a 100644
--- a/pkgs/servers/sql/postgresql/15.nix
+++ b/pkgs/servers/sql/postgresql/15.nix
@@ -1,7 +1,8 @@
 import ./generic.nix {
-  version = "15.10";
-  rev = "ref/tags/REL_15_10";
-  hash = "sha256-5RNcoqcmcYCCBK8bmz2Wruky1mzDh5SrDF3OOV31GMw=";
+  version = "15.12";
+  # "Stamp 15.12"
+  rev = "50d3d22baba63613d1f1406b2ed460dc9b03c3fc";
+  hash = "sha256-6my9UzW05iYwTWR9y/VTZ1RQVNudavMFfUT9dpUQ15o=";
   muslPatches = {
     dont-use-locale-a = {
       url = "https://git.alpinelinux.org/aports/plain/main/postgresql15/dont-use-locale-a-on-musl.patch?id=f424e934e6d076c4ae065ce45e734aa283eecb9c";
