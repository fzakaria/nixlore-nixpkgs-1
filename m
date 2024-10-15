From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gwenhywfar: 5.10.1 -> 5.11.2beta
Date: Tue, 15 Oct 2024 16:45:28 +0000
Message-ID: <348826.patch.56c5d8f3b766@nixpkgs.nixlore.dev>
In-Reply-To: <348826@nixpkgs.nixlore.dev>
References: <348826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348826/commits/56c5d8f3b7664df87ed64d98a02db6a56d226d4e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 196c6090b2c43ba5af107744a8eb28605844cdf3)
---
 pkgs/development/libraries/aqbanking/sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/aqbanking/sources.nix b/pkgs/development/libraries/aqbanking/sources.nix
index 61632662122d..dd47c74bc310 100644
--- a/pkgs/development/libraries/aqbanking/sources.nix
+++ b/pkgs/development/libraries/aqbanking/sources.nix
@@ -1,9 +1,9 @@
 {
   # https://www.aquamaniac.de/rdm/projects/gwenhywfar/files
   gwenhywfar = {
-    version = "5.10.1";
-    hash = "sha256-ovYKnd5don5X4OXvX4kx9JXB1UGtkKhB4rYjFWVUcWA=";
-    releaseId = "465";
+    version = "5.11.2beta";
+    hash = "sha256-5/KxLAktb1mPKeJVsLAD2YrBeWyFtzpXCJDb8tzzWyQ=";
+    releaseId = "518";
   };
 
   # https://www.aquamaniac.de/rdm/projects/libchipcard/files
