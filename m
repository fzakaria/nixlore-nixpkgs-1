From: "Gabriella Gonzalez" <GenuineGabriella@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/21] Exclude `pkgsLinux`
Date: Sat, 20 Jan 2024 19:31:29 +0000
Message-ID: <282401.patch.c73be487db76@nixpkgs.nixlore.dev>
In-Reply-To: <282401@nixpkgs.nixlore.dev>
References: <282401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282401/commits/c73be487db76a2efc85a4d1d6cd8c22a7e8663cf
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

… as suggested by @cole-h
---
 pkgs/top-level/release-attrpaths-superset.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/release-attrpaths-superset.nix b/pkgs/top-level/release-attrpaths-superset.nix
index 673b63a5ac34..28fe933e54f3 100644
--- a/pkgs/top-level/release-attrpaths-superset.nix
+++ b/pkgs/top-level/release-attrpaths-superset.nix
@@ -53,6 +53,7 @@ let
     pkgsStatic = true;
     pkgsCross = true;
     pkgsi686Linux = true;
+    pkgsLinux = true;
   };
 
   # No release package attrname may have any of these at a component
