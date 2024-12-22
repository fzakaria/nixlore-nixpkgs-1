From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vikunja: 0.24.5 -> 0.24.6
Date: Sun, 22 Dec 2024 21:39:12 +0000
Message-ID: <367470.patch.f2ef08c07774@nixpkgs.nixlore.dev>
In-Reply-To: <367470@nixpkgs.nixlore.dev>
References: <367470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367470/commits/f2ef08c0777437ab34abd30797e81d756bff3f8f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://vikunja.io/changelog/vikunja-v0.24.6-was-released
(cherry picked from commit 4b6fc85c858c5a5864c4054a7930001dd00f47a0)
---
 pkgs/by-name/vi/vikunja/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vikunja/package.nix b/pkgs/by-name/vi/vikunja/package.nix
index 421a8d52d333..7948d5aa5e35 100644
--- a/pkgs/by-name/vi/vikunja/package.nix
+++ b/pkgs/by-name/vi/vikunja/package.nix
@@ -11,12 +11,12 @@
 }:
 
 let
-  version = "0.24.5";
+  version = "0.24.6";
   src = fetchFromGitHub {
     owner = "go-vikunja";
     repo = "vikunja";
     rev = "v${version}";
-    hash = "sha256-P5H+NfjE8wTmPD1VOI72hPi2DlDb4pCyq0nphK1VGK0=";
+    hash = "sha256-yUUZ6gPI2Bte36HzfUE6z8B/I1NlwWDSJA2pwkuzd34=";
   };
 
   frontend = stdenv.mkDerivation (finalAttrs: {
