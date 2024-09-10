From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.iottycloud: 0.1.3 -> 0.2.1
Date: Tue, 10 Sep 2024 15:50:14 +0000
Message-ID: <341042.patch.951dc5a32597@nixpkgs.nixlore.dev>
In-Reply-To: <341042@nixpkgs.nixlore.dev>
References: <341042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341042/commits/951dc5a32597c41e2c6a10f6f9355c62aac3288d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pburgio/iottyCloud/compare/c328cc497bf58a1da148ea88e309129177d69af0...v0.2.1

Changelog: https://github.com/pburgio/iottyCloud/releases/tag/v0.2.1
---
 pkgs/development/python-modules/iottycloud/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/iottycloud/default.nix b/pkgs/development/python-modules/iottycloud/default.nix
index bd710c5e3cb8..0f9b72bd9186 100644
--- a/pkgs/development/python-modules/iottycloud/default.nix
+++ b/pkgs/development/python-modules/iottycloud/default.nix
@@ -10,15 +10,14 @@
 
 buildPythonPackage rec {
   pname = "iottycloud";
-  version = "0.1.3";
+  version = "0.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pburgio";
     repo = "iottyCloud";
-    # https://github.com/pburgio/iottyCloud/issues/1
-    rev = "c328cc497bf58a1da148ea88e309129177d69af0";
-    hash = "sha256-G06kvp4VG0OmZxDqvKnMJ+uD+6i5BFL/Iuke4vOdO/k=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-EtAAUyVL7FTn0VoGmU5bU9XouMuEQUOx2t6j/wd1OEo=";
   };
 
   build-system = [ hatchling ];
