From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyradio: 0.9.3.2 -> 0.9.3.3
Date: Sat, 20 Apr 2024 11:31:36 +0000
Message-ID: <305528.patch.ab9bb5341873@nixpkgs.nixlore.dev>
In-Reply-To: <305528@nixpkgs.nixlore.dev>
References: <305528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305528/commits/ab9bb53418734a49c2298ab85fa145819f1efd32
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/coderholic/pyradio/compare/refs/tags/0.9.3.2...0.9.3.3

Changelog: https://github.com/coderholic/pyradio/releases/tag/0.9.3.3
---
 pkgs/applications/audio/pyradio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/pyradio/default.nix b/pkgs/applications/audio/pyradio/default.nix
index e3bf3acf98d9..dd328eb6d057 100644
--- a/pkgs/applications/audio/pyradio/default.nix
+++ b/pkgs/applications/audio/pyradio/default.nix
@@ -6,13 +6,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "pyradio";
-  version = "0.9.3.2";
+  version = "0.9.3.3";
 
   src = fetchFromGitHub {
     owner = "coderholic";
     repo = "pyradio";
     rev = "refs/tags/${version}";
-    hash = "sha256-aIWU68bdPUsIh8QRNnF0NcK7FemmYyUHbJg9KcUALBk=";
+    hash = "sha256-JKgUy0Dtp0DGPu9NbWzuoJ7U0JeqQ/PxocMVF0nFze0=";
   };
 
   nativeBuildInputs = [
