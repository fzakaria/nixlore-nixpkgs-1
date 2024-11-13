From: =?utf-8?q?Tom_Houl=C3=A9?= <tom@tomhoule.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] backblaze-b2: remove tomhoule as maintainer
Date: Wed, 13 Nov 2024 19:20:17 +0000
Message-ID: <355736.patch.01033be4e0e4@nixpkgs.nixlore.dev>
In-Reply-To: <355736@nixpkgs.nixlore.dev>
References: <355736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355736/commits/01033be4e0e4cf6bc3f26529177be42f217db8c1
X-GitHub-Login: tomhoule
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have the bandwidth or python expertise to maintain this derivation
and/or its dependencies actively.
---
 pkgs/by-name/ba/backblaze-b2/package.nix                       | 2 +-
 pkgs/development/python-modules/phx-class-registry/default.nix | 1 -
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/backblaze-b2/package.nix b/pkgs/by-name/ba/backblaze-b2/package.nix
index b7e2265c4915..1cae842f5c18 100644
--- a/pkgs/by-name/ba/backblaze-b2/package.nix
+++ b/pkgs/by-name/ba/backblaze-b2/package.nix
@@ -98,7 +98,7 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://github.com/Backblaze/B2_Command_Line_Tool";
     changelog = "https://github.com/Backblaze/B2_Command_Line_Tool/blob/v${version}/CHANGELOG.md";
     license = licenses.mit;
-    maintainers = with maintainers; [ hrdinka tomhoule ];
+    maintainers = with maintainers; [ hrdinka ];
     mainProgram = "backblaze-b2";
   };
 }
diff --git a/pkgs/development/python-modules/phx-class-registry/default.nix b/pkgs/development/python-modules/phx-class-registry/default.nix
index 8843e0039ad8..29255f6bfd50 100644
--- a/pkgs/development/python-modules/phx-class-registry/default.nix
+++ b/pkgs/development/python-modules/phx-class-registry/default.nix
@@ -28,7 +28,6 @@ buildPythonPackage rec {
     license = licenses.mit;
     maintainers = with maintainers; [
       hrdinka
-      tomhoule
     ];
   };
 }
