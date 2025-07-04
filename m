From: "tsandrini" <t@tsandrini.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] mktxp: 1.2.14 -> 1.2.15
Date: Fri, 04 Jul 2025 23:14:33 +0000
Message-ID: <422550.patch.5ea4a8c85b7f@nixpkgs.nixlore.dev>
In-Reply-To: <422550@nixpkgs.nixlore.dev>
References: <422550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422550/commits/5ea4a8c85b7fc945d929e35d443c2c4c462eef66
X-GitHub-Login: tsandrini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mk/mktxp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mk/mktxp/package.nix b/pkgs/by-name/mk/mktxp/package.nix
index f1b5256f5369..c3a259981cfd 100644
--- a/pkgs/by-name/mk/mktxp/package.nix
+++ b/pkgs/by-name/mk/mktxp/package.nix
@@ -6,7 +6,7 @@
   which,
 }:
 let
-  version = "1.2.14";
+  version = "1.2.15";
 in
 python3Packages.buildPythonApplication {
   pname = "mktxp";
@@ -17,7 +17,7 @@ python3Packages.buildPythonApplication {
     owner = "akpw";
     repo = "mktxp";
     tag = "v${version}";
-    hash = "sha256-4+0aw/r71FcVrxASco3AkYzi7zbFeiEkJB7acGdb1FQ=";
+    hash = "sha256-I3V1P3/+60oLz7jscLPBWgD/V2myG0cz7X6srVQ4BO0=";
   };
 
   nativeBuildInputs = with python3Packages; [
