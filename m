From: "0xthefr34k" <tayayassine6@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] powerview: init at 2025.0.4
Date: Sat, 15 Mar 2025 01:16:35 +0000
Message-ID: <389987.patch.471d27d7ebbc@nixpkgs.nixlore.dev>
In-Reply-To: <389987@nixpkgs.nixlore.dev>
References: <389987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389987/commits/471d27d7ebbca0014e7f7d4f9fd2afb616102fa2
X-GitHub-Login: 0xTheFr34k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/powerview/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/powerview/package.nix b/pkgs/by-name/po/powerview/package.nix
index 3ce5c46d8ab9..31665ffd3b72 100644
--- a/pkgs/by-name/po/powerview/package.nix
+++ b/pkgs/by-name/po/powerview/package.nix
@@ -12,7 +12,7 @@ python3Packages.buildPythonApplication rec {
     owner = "aniqfakhrul";
     repo = "powerview.py";
     rev = "main";
-    hash = "sha256-855smi1qmEgeso30fXj2ivnvVYtAUrs3ps0EclDbZz0=";
+    hash = "sha256-8ZTbPtmdyvDTJ1Um0tFUJ8rMsOp+lQhgnAj42LJbUwk=";
   };
 
   build-system = with python3Packages; [
