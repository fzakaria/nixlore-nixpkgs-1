From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ghapi: 2.1.6 -> 2.1.7
Date: Sat, 12 Dec 2026 01:50:06 +0000
Message-ID: <601125.patch.a7570f06c8fc@nixpkgs.nixlore.dev>
In-Reply-To: <601125@nixpkgs.nixlore.dev>
References: <601125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601125/commits/a7570f06c8fcad49a6b3f9252761c606198a2f40
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ghapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ghapi/default.nix b/pkgs/development/python-modules/ghapi/default.nix
index 0deffd2fa013..cc677e9efc10 100644
--- a/pkgs/development/python-modules/ghapi/default.nix
+++ b/pkgs/development/python-modules/ghapi/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ghapi";
-  version = "2.1.6";
+  version = "2.1.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AnswerDotAI";
     repo = "ghapi";
     tag = finalAttrs.version;
-    hash = "sha256-yjn7hxiunK2/IcCeCRgk4Z4Fvsh2pwWu/ozBqmBe+jI=";
+    hash = "sha256-MIxogtl8NxV0ix3esWUn4LMExsRZACZBio6iwrNsL9M=";
   };
 
   build-system = [ setuptools ];
