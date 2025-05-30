From: "MikeHorn-git" <123373126+MikeHorn-git@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/by-name/us/usnparser/package.nix
Date: Fri, 30 May 2025 15:29:31 +0000
Message-ID: <412378.patch.44abf922a72b@nixpkgs.nixlore.dev>
In-Reply-To: <412378@nixpkgs.nixlore.dev>
References: <412378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412378/commits/44abf922a72b76ad78050a05c4194e23ba9d9de9
X-GitHub-Login: MikeHorn-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: emaryn <197520219+emaryn@users.noreply.github.com>
---
 pkgs/by-name/us/usnparser/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/us/usnparser/package.nix b/pkgs/by-name/us/usnparser/package.nix
index 586cacc50656..f913afa120ca 100644
--- a/pkgs/by-name/us/usnparser/package.nix
+++ b/pkgs/by-name/us/usnparser/package.nix
@@ -16,7 +16,7 @@ python3.pkgs.buildPythonApplication {
   };
 
   meta = {
-    description = "A Python script to parse the NTFS USN Journal";
+    description = "Python script to parse the NTFS USN Journal";
     homepage = "https://github.com/PoorBillionaire/USN-Journal-Parser";
     license = lib.licenses.asl20;
     platforms = lib.platforms.all;
