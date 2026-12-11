From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hstspreload: 2026.11.1 -> 2026.12.1
Date: Fri, 11 Dec 2026 23:01:04 +0000
Message-ID: <601076.patch.bda03e2ed77b@nixpkgs.nixlore.dev>
In-Reply-To: <601076@nixpkgs.nixlore.dev>
References: <601076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601076/commits/bda03e2ed77b575e03295b9a490aa21c1486b0de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hstspreload/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hstspreload/default.nix b/pkgs/development/python-modules/hstspreload/default.nix
index eb1cd91bd2bc..1fbdb40a0ffd 100644
--- a/pkgs/development/python-modules/hstspreload/default.nix
+++ b/pkgs/development/python-modules/hstspreload/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "hstspreload";
-  version = "2026.11.1";
+  version = "2026.12.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sethmlarson";
     repo = "hstspreload";
     tag = finalAttrs.version;
-    hash = "sha256-DCoaWr+io5muRDF78sfG6LnTgfASpgVkVrGvTLJaMWQ=";
+    hash = "sha256-W+fT2XKUeXPXoSevM6bHB5qmBCmFvhPeS+1VrB4z95s=";
   };
 
   build-system = [ setuptools ];
