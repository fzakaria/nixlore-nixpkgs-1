From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.diffimg: remove erroned attribute
Date: Fri, 11 Dec 2026 23:01:04 +0000
Message-ID: <601075.patch.27a5b23ed907@nixpkgs.nixlore.dev>
In-Reply-To: <601075@nixpkgs.nixlore.dev>
References: <601075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601075/commits/27a5b23ed9073bdc66dfacb830351579b6a78eef
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/diffimg/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/diffimg/default.nix b/pkgs/development/python-modules/diffimg/default.nix
index 2910e6ecf7c5..587cc19d20e8 100644
--- a/pkgs/development/python-modules/diffimg/default.nix
+++ b/pkgs/development/python-modules/diffimg/default.nix
@@ -12,7 +12,6 @@ buildPythonPackage {
   pname = "diffimg";
   version = "0.3.0"; # github recognized 0.1.3, there's a v0.1.5 tag and setup.py says 0.3.0
 
-  __structureAttrs = true;
   pyproject = true;
 
   src = fetchFromGitHub {
