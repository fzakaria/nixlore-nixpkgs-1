From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] factorio: stylistic changes from PR review
Date: Tue, 22 Oct 2024 12:10:36 +0000
Message-ID: <350475.patch.36534d1172c9@nixpkgs.nixlore.dev>
In-Reply-To: <350475@nixpkgs.nixlore.dev>
References: <350475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350475/commits/36534d1172c9763449b7355be47653b017cb1de1
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/factorio/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/factorio/package.nix b/pkgs/by-name/fa/factorio/package.nix
index a4d72af4b29e..ebeb71d4e245 100644
--- a/pkgs/by-name/fa/factorio/package.nix
+++ b/pkgs/by-name/fa/factorio/package.nix
@@ -71,10 +71,10 @@ let
 
     Note the ultimate "_" is replaced with "-" in the --name arg!
 
-    If you go this route you might want to tell nix to explicitly hold on to the
-    source tarball. Otherwise it could get GC'd from the nix store and you'd
+    If you go this route you might want to tell Nix to explicitly hold on to the
+    source tarball. Otherwise it could get GC'd from the Nix store and you'd
     have to redownload it next time the package wants to rebuild to use a newer
-    dependency. E.g. if you're using nixos:
+    dependency. E.g. if you're using NixOS:
 
       system.extraDependencies = [
         factorio.src
