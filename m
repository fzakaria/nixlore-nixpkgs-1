From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] aligator: 0.11.0 -> 0.12.0
Date: Tue, 18 Mar 2025 10:44:03 +0000
Message-ID: <390922.patch.b7569d37690e@nixpkgs.nixlore.dev>
In-Reply-To: <390922@nixpkgs.nixlore.dev>
References: <390922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390922/commits/b7569d37690e0c77d5ef2d03d65c53cda940d5f9
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Simple-Robotics/aligator/compare/refs/tags/v0.11.0...v0.12.0

Changelog: https://github.com/Simple-Robotics/aligator/blob/v0.12.0/CHANGELOG.md
---
 pkgs/by-name/al/aligator/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/aligator/package.nix b/pkgs/by-name/al/aligator/package.nix
index 228416db146d..6b80cc99aac9 100644
--- a/pkgs/by-name/al/aligator/package.nix
+++ b/pkgs/by-name/al/aligator/package.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "aligator";
-  version = "0.11.0";
+  version = "0.12.0";
 
   src = fetchFromGitHub {
     owner = "Simple-Robotics";
     repo = "aligator";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-w6oYy7lg1uGEp+yfvjQ644kqfFp1u9VdrJl0GkyptUs=";
+    hash = "sha256-oy2qcJbIGr5pe+XYWKntfsc6Ie7oEU1qqrPXjuqULmY=";
   };
 
   outputs = [
