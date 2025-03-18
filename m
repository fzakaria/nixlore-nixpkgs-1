From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] aligator: 0.8.0 -> 0.11.0
Date: Tue, 18 Mar 2025 10:44:00 +0000
Message-ID: <390922.patch.2bb7f46e4b2a@nixpkgs.nixlore.dev>
In-Reply-To: <390922@nixpkgs.nixlore.dev>
References: <390922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390922/commits/2bb7f46e4b2a188bf93a5cc2e996c20c8e753653
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Simple-Robotics/aligator/compare/v0.8.0...v0.11.0

Changelog: https://github.com/Simple-Robotics/aligator/blob/v0.11.0/CHANGELOG.md
---
 pkgs/by-name/al/aligator/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/aligator/package.nix b/pkgs/by-name/al/aligator/package.nix
index e7cb03a8771e..d38ac7e2d9ff 100644
--- a/pkgs/by-name/al/aligator/package.nix
+++ b/pkgs/by-name/al/aligator/package.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "aligator";
-  version = "0.8.0";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "Simple-Robotics";
     repo = "aligator";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-o4QjxTaZUa17hZsCv4hCI2cedaHoojBtLe8SVUkl0bo=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-w6oYy7lg1uGEp+yfvjQ644kqfFp1u9VdrJl0GkyptUs=";
   };
 
   outputs = [
