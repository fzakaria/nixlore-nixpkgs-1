From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.mlxtend: cleanup unused old numpy_1 argument
Date: Sun, 23 Mar 2025 17:33:32 +0000
Message-ID: <392453.patch.475d8959f1bf@nixpkgs.nixlore.dev>
In-Reply-To: <392453@nixpkgs.nixlore.dev>
References: <392453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392453/commits/475d8959f1bf3cbd9aa9a730c62ea5fd5651f9eb
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9110407f62978963a20e2b10574d7986b4f330b3)
---
 pkgs/development/python-modules/mlxtend/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/mlxtend/default.nix b/pkgs/development/python-modules/mlxtend/default.nix
index 61c4acfa2460..d6e970dbd719 100644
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
