From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.private-gpt: Fix build
Date: Tue, 12 Nov 2024 11:04:12 +0000
Message-ID: <355396.patch.f551260267fa@nixpkgs.nixlore.dev>
In-Reply-To: <355396@nixpkgs.nixlore.dev>
References: <355396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355396/commits/f551260267fa93d066a8b0a01f66ef032b14405b
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add python-multipart to pythonRelaxDeps

Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 pkgs/development/python-modules/private-gpt/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/private-gpt/default.nix b/pkgs/development/python-modules/private-gpt/default.nix
index 4642f2dd3221..3ed427b468ea 100644
--- a/pkgs/development/python-modules/private-gpt/default.nix
+++ b/pkgs/development/python-modules/private-gpt/default.nix
@@ -47,6 +47,7 @@ buildPythonPackage rec {
     "fastapi"
     "llama-index-core"
     "llama-index-readers-file"
+    "python-multipart"
   ];
 
   dependencies = [
