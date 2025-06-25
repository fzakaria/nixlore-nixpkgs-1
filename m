From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poliedros: 1.0.1 -> 1.5.0
Date: Wed, 25 Jun 2025 06:01:05 +0000
Message-ID: <419788.patch.ea13ae305692@nixpkgs.nixlore.dev>
In-Reply-To: <419788@nixpkgs.nixlore.dev>
References: <419788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419788/commits/ea13ae3056922422e18809c548e8d868f7a3b8a1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/poliedros/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/poliedros/package.nix b/pkgs/by-name/po/poliedros/package.nix
index c1d36e41db39..48bb166275a2 100644
--- a/pkgs/by-name/po/poliedros/package.nix
+++ b/pkgs/by-name/po/poliedros/package.nix
@@ -14,7 +14,7 @@
   nix-update-script,
 }:
 let
-  version = "1.0.1";
+  version = "1.5.0";
 in
 python3Packages.buildPythonApplication {
   pname = "poliedros";
@@ -25,7 +25,7 @@ python3Packages.buildPythonApplication {
     owner = "kriptolix";
     repo = "Poliedros";
     tag = "v${version}";
-    hash = "sha256-1lYEsfyl6ckH1TmMLRP+flnm77INiA8ntnGVWnwpLvs=";
+    hash = "sha256-1itBovF5xGB8zMedtKKcQ2FJeOd5gT1COrJtwEOgdbk=";
   };
 
   nativeBuildInputs = [
