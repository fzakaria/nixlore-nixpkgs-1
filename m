From: "Manuel Bergler" <berglerma@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gwenhywfar: 6.11.2beta -> 5.12.1
Date: Sun, 12 Jan 2025 11:36:32 +0000
Message-ID: <373153.patch.2aa96fe7e06a@nixpkgs.nixlore.dev>
In-Reply-To: <373153@nixpkgs.nixlore.dev>
References: <373153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373153/commits/2aa96fe7e06a4f6f751bb9d207a5813e8c6ab4d5
X-GitHub-Login: Corristo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/aqbanking/sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/aqbanking/sources.nix b/pkgs/development/libraries/aqbanking/sources.nix
index 0381db1f9b68..bdaa76ced6a5 100644
--- a/pkgs/development/libraries/aqbanking/sources.nix
+++ b/pkgs/development/libraries/aqbanking/sources.nix
@@ -1,9 +1,9 @@
 {
   # https://www.aquamaniac.de/rdm/projects/gwenhywfar/files
   gwenhywfar = {
-    version = "5.11.2beta";
-    hash = "sha256-5/KxLAktb1mPKeJVsLAD2YrBeWyFtzpXCJDb8tzzWyQ=";
-    releaseId = "518";
+    version = "5.12.1";
+    hash = "sha256-0YhEi5w6lwlyFCLuATS50Ld5CrdRQFjZngQ5njlGXdo=";
+    releaseId = "533";
   };
 
   # https://www.aquamaniac.de/rdm/projects/libchipcard/files
