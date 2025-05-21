From: "Nicodemus Paradiso" <nicodemus26@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] Switch from `format = "pyproject";` to `pyproject = true;`
Date: Wed, 21 May 2025 21:58:41 +0000
Message-ID: <409562.patch.cb71a6a1cbaa@nixpkgs.nixlore.dev>
In-Reply-To: <409562@nixpkgs.nixlore.dev>
References: <409562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409562/commits/cb71a6a1cbaab8dbdd03f88bcf1da207febbe7d8
X-GitHub-Login: nicodemus26
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/niimprint/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/niimprint/package.nix b/pkgs/by-name/ni/niimprint/package.nix
index f10c6229d378..a63ec6b89c23 100644
--- a/pkgs/by-name/ni/niimprint/package.nix
+++ b/pkgs/by-name/ni/niimprint/package.nix
@@ -15,7 +15,7 @@ python3.pkgs.buildPythonPackage rec {
     hash = "sha256-+YISYchdqeVKrQ0h2cj5Jy2ezMjnQcWCCYm5f95H9dI="; # Needs to be updated
   };
 
-  format = "pyproject";
+  pyproject = true;
 
   # Relax Pillow version constraint to work with newer versions
   postPatch = ''
