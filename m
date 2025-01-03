From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] galene: 0.9.1 -> 0.96
Date: Fri, 03 Jan 2025 16:32:20 +0000
Message-ID: <370660.patch.3d5cf8110d9f@nixpkgs.nixlore.dev>
In-Reply-To: <370660@nixpkgs.nixlore.dev>
References: <370660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370660/commits/3d5cf8110d9fba048ee4909fd9629484f14f732e
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jech/galene/compare/galene-0.9.1...galene-0.96

Changelog: https://github.com/jech/galene/raw/galene-0.96/CHANGES
---
 pkgs/by-name/ga/galene/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ga/galene/package.nix b/pkgs/by-name/ga/galene/package.nix
index 6bc8b9fdc23f..b8e5b2e4cf78 100644
--- a/pkgs/by-name/ga/galene/package.nix
+++ b/pkgs/by-name/ga/galene/package.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "galene";
-  version = "0.9.1";
+  version = "0.96";
 
   src = fetchFromGitHub {
     owner = "jech";
     repo = "galene";
     rev = "galene-${version}";
-    hash = "sha256-Ky38PM9HX1jV1LTMUeqaY8fUjZAxe4uK52YKQF8WOMA=";
+    hash = "sha256-E/xFh60Fzy/bRX414N1Juc7j4D8fN8CEDYPOUrNp5/4=";
   };
 
-  vendorHash = "sha256-U8DH3b2KbFQbEV+7suVsBiTA42FEl6DebH+GJDaH6aE=";
+  vendorHash = "sha256-LDLKjD4qYn/Aae6GUX6gZ57+MUfKc058H+YHM0bNZV0=";
 
   ldflags = [ "-s" "-w" ];
   preCheck = "export TZ=UTC";
