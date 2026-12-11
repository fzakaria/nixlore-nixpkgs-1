From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cgtcalc: 0.1.0-unstable-2026-11-26 -> 0.1.0-unstable-2026-12-03
Date: Fri, 11 Dec 2026 17:01:58 +0000
Message-ID: <600908.patch.7650e7741456@nixpkgs.nixlore.dev>
In-Reply-To: <600908@nixpkgs.nixlore.dev>
References: <600908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600908/commits/7650e77414561690cf2f84a7adee1b7721e43c88
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cg/cgtcalc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cg/cgtcalc/package.nix b/pkgs/by-name/cg/cgtcalc/package.nix
index c8f7e65cbffe..beebb7d68e95 100644
--- a/pkgs/by-name/cg/cgtcalc/package.nix
+++ b/pkgs/by-name/cg/cgtcalc/package.nix
@@ -9,13 +9,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "cgtcalc";
-  version = "0.1.0-unstable-2026-11-26";
+  version = "0.1.0-unstable-2026-12-03";
 
   src = fetchFromGitHub {
     owner = "mattjgalloway";
     repo = "cgtcalc";
-    rev = "274469630b2d0c7e7c875321731c440edf97d97f";
-    hash = "sha256-puop8lWi11bPodsDV+kdsss0YTwvJtDvt4yFPoKHNRY=";
+    rev = "67799a9b666d4050d47a0e3338578579c5c465c1";
+    hash = "sha256-uCCd3xFbeabNMZjglJDobNtvcVZ+BFczzPEuVhwLQps=";
   };
   nativeBuildInputs = [
     swift
