From: "peigongdsd" <peigong2013@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] modified: maintainers/maintainer-list.nix modified: pkgs/applications/virtualization/kvmtool/default.nix
Date: Thu, 13 Jun 2024 21:14:20 +0000
Message-ID: <319654.patch.9f96a4060f64@nixpkgs.nixlore.dev>
In-Reply-To: <319654@nixpkgs.nixlore.dev>
References: <319654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319654/commits/9f96a4060f64fab9bb6cc6be68f8a71f302e67df
X-GitHub-Login: peigongdsd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                      | 2 +-
 pkgs/applications/virtualization/kvmtool/default.nix | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7dd0f6cdcc64..79142de64d0e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16013,7 +16013,7 @@
   peigongdsd = {
     email = "peigong2013@outlook.com";
     github = "peigongdsd";
-    githubId = 	51317171;
+    githubId = 51317171;
     name = "Peilin Lee";
   };
   pelme = {
diff --git a/pkgs/applications/virtualization/kvmtool/default.nix b/pkgs/applications/virtualization/kvmtool/default.nix
index b3e20aacd4e0..14055a848c13 100644
--- a/pkgs/applications/virtualization/kvmtool/default.nix
+++ b/pkgs/applications/virtualization/kvmtool/default.nix
@@ -1,13 +1,13 @@
-{ stdenv, fetchzip, lib, dtc }:
+{ stdenv, fetchgit, lib, dtc }:
 
 stdenv.mkDerivation {
   pname = "kvmtool";
   version = "unstable-2024-06-14";
 
-  src = fetchGit {
+  src = fetchgit {
     url = "https://github.com/kvmtool/kvmtool.git";
-    ref = "master";
     rev = "da4cfc3e540341b84c4bbad705b5a15865bc1f80";
+    hash = "sha256-05tNsZauOXe1L1y1YchzvLZm3xOctPJhHCjyAyRnwy4=";
   };
 
   patches = [ ./strlcpy-glibc-2.38-fix.patch ];
