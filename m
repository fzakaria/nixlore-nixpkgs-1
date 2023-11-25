From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s6: 2.12.0.0 -> 2.12.0.2
Date: Sat, 25 Nov 2023 01:44:02 +0000
Message-ID: <269771.patch.35c6db078c3d@nixpkgs.nixlore.dev>
In-Reply-To: <269771@nixpkgs.nixlore.dev>
References: <269771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269771/commits/35c6db078c3df22ad2136049bf037ff793939197
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main change is:

  bugfix: s6-svscan didn't delay killing until scan. Prepare for 2.12.0.1
  https://git.skarnet.org/cgi-bin/cgit.cgi/s6/commit/?id=2598c3ce94f6f292bdd234020709af034c27d262

which apparently had a bug in the bugfix and was amended by

  Prepare for 2.12.0.2; fix scheduling of rescans/restarts in s6-svscan
  https://git.skarnet.org/cgi-bin/cgit.cgi/s6/commit/?id=8d032b7ff814b08aba0b23c03cdd589eae98d22a
---
 pkgs/development/skaware-packages/s6/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/skaware-packages/s6/default.nix b/pkgs/development/skaware-packages/s6/default.nix
index 8a1b3aa87a6a..e772c2e4b6f2 100644
--- a/pkgs/development/skaware-packages/s6/default.nix
+++ b/pkgs/development/skaware-packages/s6/default.nix
@@ -4,8 +4,8 @@ with skawarePackages;
 
 buildPackage {
   pname = "s6";
-  version = "2.12.0.0";
-  sha256 = "sha256-mBjDqeIYGSQGJw9B00K+23oZ8Z3gBbqzxitACTAz72w=";
+  version = "2.12.0.2";
+  sha256 = "sha256-qpF+/+Eq6XN5CQ91/aSfDV8PZ81lVDaEz/BtyIFyj4w=";
 
   description = "skarnet.org's small & secure supervision software suite";
 
