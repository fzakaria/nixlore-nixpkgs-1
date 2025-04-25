From: "Valter Nazianzeno" <manipuladordedados@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emilua: fix hash
Date: Fri, 25 Apr 2025 01:14:03 +0000
Message-ID: <401593.patch.86e9dfb865d4@nixpkgs.nixlore.dev>
In-Reply-To: <401593@nixpkgs.nixlore.dev>
References: <401593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401593/commits/86e9dfb865d4c0da9e5a6af696d70e27935959ad
X-GitHub-Login: manipuladordedados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Lucas Eduardo <lucas59356@gmail.com>
---
 pkgs/development/interpreters/emilua/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/emilua/default.nix b/pkgs/development/interpreters/emilua/default.nix
index 0a80f9f9f645..c9101377e91d 100644
--- a/pkgs/development/interpreters/emilua/default.nix
+++ b/pkgs/development/interpreters/emilua/default.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "emilua";
     repo = "emilua";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0mv3z7zbpl7z7amcak0f0w7hg4w39fap2wvw33chj0pw1929zxdg=";
+    hash = "sha256-r/WfRAr8AgnZGHxzcZVLg5MHDwcOTMWqOv/Qu/75Y1c=";
   };
 
   propagatedBuildInputs = [
