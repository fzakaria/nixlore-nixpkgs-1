From: "MikeHorn-git" <123373126+MikeHorn-git@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/by-name/us/usnparser/package.nix
Date: Fri, 30 May 2025 15:29:32 +0000
Message-ID: <412378.patch.a1ae7205c736@nixpkgs.nixlore.dev>
In-Reply-To: <412378@nixpkgs.nixlore.dev>
References: <412378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412378/commits/a1ae7205c7367f32ec71e6d8ad1add5c81e69fa2
X-GitHub-Login: MikeHorn-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: emaryn <197520219+emaryn@users.noreply.github.com>
---
 pkgs/by-name/us/usnparser/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/us/usnparser/package.nix b/pkgs/by-name/us/usnparser/package.nix
index f913afa120ca..7c2e2a04c790 100644
--- a/pkgs/by-name/us/usnparser/package.nix
+++ b/pkgs/by-name/us/usnparser/package.nix
@@ -6,7 +6,7 @@
 
 python3.pkgs.buildPythonApplication {
   pname = "usnparser";
-  version = "4.1.6";
+  version = "4.1.6-unstable-2021-04-27";
 
   src = fetchFromGitHub {
     owner = "PoorBillionaire";
