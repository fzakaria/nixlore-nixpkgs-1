From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] simulide_1_1_0: 1.1.0-SR0 -> 1.1.0-SR1
Date: Mon, 09 Dec 2024 11:24:08 +0000
Message-ID: <363538.patch.0dd3453251f4@nixpkgs.nixlore.dev>
In-Reply-To: <363538@nixpkgs.nixlore.dev>
References: <363538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363538/commits/0dd3453251f4e7d0422fc524e809986250d73991
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simulide/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/simulide/package.nix b/pkgs/by-name/si/simulide/package.nix
index 1f82243942f9..0968f1f978b8 100644
--- a/pkgs/by-name/si/simulide/package.nix
+++ b/pkgs/by-name/si/simulide/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchbzr,
+  fetchFromGitHub,
   libsForQt5,
   versionNum ? "1.0.0",
 }:
@@ -28,11 +29,11 @@ let
       };
     };
     "1.1.0" = rec {
-      release = "SR0";
-      rev = "1917";
+      release = "SR1";
+      rev = "2005";
       src = fetchbzr {
         url = "https://code.launchpad.net/~arcachofo/simulide/1.1.0";
-        sha256 = "sha256-qNBaGWl89Le9uC1VFK+xYhrLzIvOIWjkQbutnrAmZ2M=";
+        sha256 = "sha256-YVQduUjPQF5KxMlm730FZTShHP/7JEcAMIFn+mQITrQ=";
         inherit rev;
       };
     };
