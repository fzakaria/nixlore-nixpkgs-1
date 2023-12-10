From: "Joshua Fern" <JoshuaFern@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Change sha256 to hash
Date: Sun, 10 Dec 2023 15:22:38 +0000
Message-ID: <273370.patch.9eae4efefaf7@nixpkgs.nixlore.dev>
In-Reply-To: <273370@nixpkgs.nixlore.dev>
References: <273370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273370/commits/9eae4efefaf739c20e9a0e3f3ceb00300628d58b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/by-name/mu/mugshot/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mu/mugshot/package.nix b/pkgs/by-name/mu/mugshot/package.nix
index 38f5f662bc7a..66150273fede 100644
--- a/pkgs/by-name/mu/mugshot/package.nix
+++ b/pkgs/by-name/mu/mugshot/package.nix
@@ -24,7 +24,7 @@ python3Packages.buildPythonApplication rec {
     owner = "bluesabre";
     repo = "mugshot";
     rev = "mugshot-${version}";
-    sha256 = "sha256-RjD7IUBHqmB4DJ1abATYDPZLIHVwiXblWvWcq6xjhQk=";
+    hash = "sha256-RjD7IUBHqmB4DJ1abATYDPZLIHVwiXblWvWcq6xjhQk=";
   };
 
   nativeBuildInputs = [
