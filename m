From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] protonplus: 0.4.13 -> 0.4.17
Date: Sun, 15 Sep 2024 19:20:04 +0000
Message-ID: <342129.patch.c74c299da397@nixpkgs.nixlore.dev>
In-Reply-To: <342129@nixpkgs.nixlore.dev>
References: <342129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342129/commits/c74c299da3971ae62366d83dc397749cdce57d96
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Vysp3r/ProtonPlus/releases/tag/v0.4.17
Diff: https://github.com/Vysp3r/ProtonPlus/compare/v0.4.13...v0.4.17
---
 pkgs/by-name/pr/protonplus/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/protonplus/package.nix b/pkgs/by-name/pr/protonplus/package.nix
index b6754c63a426..9e79050c2abf 100644
--- a/pkgs/by-name/pr/protonplus/package.nix
+++ b/pkgs/by-name/pr/protonplus/package.nix
@@ -20,13 +20,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "protonplus";
-  version = "0.4.13";
+  version = "0.4.17";
 
   src = fetchFromGitHub {
     owner = "Vysp3r";
     repo = "protonplus";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-eIW30Tl/vOLXlUXiN3lAcww7Ipkfshzilb9ntxjF8C0=";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-2M/RMm2zoFjRbuJmRtH9Nl1lhvHYmXoWzjH3+8eK360=";
   };
 
   nativeBuildInputs = [
