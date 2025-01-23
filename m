From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python312Packages.mlxtend: cleanup unused old numpy_1 argument
Date: Thu, 23 Jan 2025 17:05:08 +0000
Message-ID: <376175.patch.9110407f6297@nixpkgs.nixlore.dev>
In-Reply-To: <376175@nixpkgs.nixlore.dev>
References: <376175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376175/commits/9110407f62978963a20e2b10574d7986b4f330b3
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mlxtend/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/mlxtend/default.nix b/pkgs/development/python-modules/mlxtend/default.nix
index 1ee22516471f..87f82295d1e8 100644
--- a/pkgs/development/python-modules/mlxtend/default.nix
+++ b/pkgs/development/python-modules/mlxtend/default.nix
@@ -7,7 +7,6 @@
   pytestCheckHook,
   scipy,
   numpy,
-  numpy_1,
   scikit-learn,
   pandas,
   matplotlib,
