From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] postgresql_16: 16.6 -> 16.8
Date: Fri, 21 Feb 2025 14:10:35 +0000
Message-ID: <383948.patch.3cf736af2c9b@nixpkgs.nixlore.dev>
In-Reply-To: <383948@nixpkgs.nixlore.dev>
References: <383948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383948/commits/3cf736af2c9b0126ed2d416849907852c2feff85
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog:
https://www.postgresql.org/about/news/postgresql-173-167-1511-1416-and-1319-released-3015/
https://www.postgresql.org/about/news/out-of-cycle-release-scheduled-for-february-20-2025-3016/

Co-authored-by: Wolfgang Walther <walther@technowledgy.de>
(cherry picked from commit 172fa69cbdf07b2e4a9d2c84929c7d65cebe6156)
---
 pkgs/servers/sql/postgresql/16.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/16.nix b/pkgs/servers/sql/postgresql/16.nix
index 4ce791d49b19..6213c4d1b25c 100644
--- a/pkgs/servers/sql/postgresql/16.nix
+++ b/pkgs/servers/sql/postgresql/16.nix
@@ -1,7 +1,8 @@
 import ./generic.nix {
-  version = "16.6";
-  rev = "ref/tags/REL_16_6";
-  hash = "sha256-cw/bSR9ZI6HFtbSTQxvuB7ng7V6g5SZZ7B0oMCz4E7Q=";
+  version = "16.8";
+  # "Stamp 16.8"
+  rev = "71eb35c0b18de96537bd3876ec9bf8075bfd484f";
+  hash = "sha256-nVUGBuvCDFXozTyEDAAQa+IR3expCdztH90J68FhAXQ=";
   muslPatches = {
     dont-use-locale-a = {
       url = "https://git.alpinelinux.org/aports/plain/main/postgresql16/dont-use-locale-a-on-musl.patch?id=08a24be262339fd093e641860680944c3590238e";
