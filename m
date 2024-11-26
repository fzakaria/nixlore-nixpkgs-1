From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_scheherazade-new:_4.000_=E2=86=92_4.300?=
Date: Tue, 26 Nov 2024 20:58:03 +0000
Message-ID: <359413.patch.9d87d564aebe@nixpkgs.nixlore.dev>
In-Reply-To: <359413@nixpkgs.nixlore.dev>
References: <359413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359413/commits/9d87d564aebee49642e3081b383d85c1bb345f8b
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/scheherazade/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/scheherazade/default.nix b/pkgs/data/fonts/scheherazade/default.nix
index 81adc546e444..0ef80fb9ef99 100644
--- a/pkgs/data/fonts/scheherazade/default.nix
+++ b/pkgs/data/fonts/scheherazade/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenvNoCC, fetchzip, version ? "4.000" }:
+{ lib, stdenvNoCC, fetchzip, version ? "4.300" }:
 
 let
   new = lib.versionAtLeast version "3.000";
@@ -6,6 +6,7 @@ let
     "2.100" = "sha256-d2UyOOOnmE1afCwyIrM1bL3lQC7XRwh03hzetk/4V30=";
     "3.300" = "sha256-LaaA6DWAE2dcwVVX4go9cJaiuwI6efYbPk82ym3W3IY=";
     "4.000" = "sha256-FhgHlHCfojIl3Y11EDYhNTmLYwQ60OrwnA9nbZbZGJE=";
+    "4.300" = "sha256-djUZyBJaX6cFG4SYn+HIldNhRQ4Hg+Jt3uDfYzo9H5o=";
   }."${version}";
   pname = "scheherazade${lib.optionalString new "-new"}";
 in
