From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.opuslib-next: 1.3.1 -> 1.3.2
Date: Sat, 12 Dec 2026 18:24:26 +0000
Message-ID: <601454.patch.0f5c01fe5a57@nixpkgs.nixlore.dev>
In-Reply-To: <601454@nixpkgs.nixlore.dev>
References: <601454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601454/commits/0f5c01fe5a57451645da0f2e91d11378f9980d39
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kalicyh/opuslib-next/compare/v1.3.1...v1.3.2

Changelog: https://github.com/kalicyh/opuslib-next/releases/tag/v1.3.2
---
 pkgs/development/python-modules/opuslib-next/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/opuslib-next/default.nix b/pkgs/development/python-modules/opuslib-next/default.nix
index 9a061365d191..a458cebf0e87 100644
--- a/pkgs/development/python-modules/opuslib-next/default.nix
+++ b/pkgs/development/python-modules/opuslib-next/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "opuslib-next";
-  version = "1.3.1";
+  version = "1.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kalicyh";
     repo = "opuslib-next";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5pfv1wMqFuduoUn3HzVuygJdnpfTY/MdXhYZ5S83B2g=";
+    hash = "sha256-y1ScyRrO331tYxu0ZVsijKPq53T2vgBQPHKGKNQl/Ls=";
   };
 
   patches = [
