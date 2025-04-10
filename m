From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dput-ng: 1.40 -> 1.42
Date: Thu, 10 Apr 2025 15:12:12 +0000
Message-ID: <397702.patch.c2e4e67cf43e@nixpkgs.nixlore.dev>
In-Reply-To: <397702@nixpkgs.nixlore.dev>
References: <397702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397702/commits/c2e4e67cf43e6eb0bc1a18de877fb2282d9b91d1
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dp/dput-ng/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dp/dput-ng/package.nix b/pkgs/by-name/dp/dput-ng/package.nix
index ababbef6edf0..ec8978f63f7d 100644
--- a/pkgs/by-name/dp/dput-ng/package.nix
+++ b/pkgs/by-name/dp/dput-ng/package.nix
@@ -5,7 +5,7 @@
   nix-update-script,
 }:
 let
-  version = "1.40";
+  version = "1.42";
 in
 python3.pkgs.buildPythonApplication {
   pname = "dput-ng";
@@ -16,8 +16,8 @@ python3.pkgs.buildPythonApplication {
     domain = "salsa.debian.org";
     owner = "debian";
     repo = "dput-ng";
-    rev = "refs/tags/${version}";
-    hash = "sha256-97NrRUmIjrP41NyI4KOEzHLlaqxehZIhSVyx9hRZ0dw=";
+    tag = "debian/${version}";
+    hash = "sha256-v1Q2vPQcghHZXSxnbjZ/0wFVNj1ApKFduUkEhBea1hI=";
   };
 
   build-system = with python3.pkgs; [
