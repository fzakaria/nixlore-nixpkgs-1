From: "blackzeshi" <105582686+zeshi09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/26] pyproject=true
Date: Wed, 12 Feb 2025 13:47:47 +0000
Message-ID: <381460.patch.0b5936dd53cb@nixpkgs.nixlore.dev>
In-Reply-To: <381460@nixpkgs.nixlore.dev>
References: <381460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381460/commits/0b5936dd53cbf27794e04ccb7c86380bf720ba44
X-GitHub-Login: zeshi09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/posting/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/posting/default.nix b/pkgs/development/python-modules/posting/default.nix
index cb12ca5be9ab..f0886c6a80ca 100644
--- a/pkgs/development/python-modules/posting/default.nix
+++ b/pkgs/development/python-modules/posting/default.nix
@@ -59,7 +59,7 @@
       textual-2_1_2
     ];
 
-    format = "pyproject";
+    pyproject = true;
     nativeBuildInputs = [
       hatchling
     ];
