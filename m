From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] iferr: fix meta eval
Date: Fri, 05 Apr 2024 09:15:58 +0000
Message-ID: <301778.patch.584322317f4a@nixpkgs.nixlore.dev>
In-Reply-To: <301778@nixpkgs.nixlore.dev>
References: <301778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301778/commits/584322317f4ab858549293005c4633dde3f2ebaf
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/iferr/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/iferr/default.nix b/pkgs/development/tools/iferr/default.nix
index 34ee7eaa99da..bf970ce1e9de 100644
--- a/pkgs/development/tools/iferr/default.nix
+++ b/pkgs/development/tools/iferr/default.nix
@@ -20,7 +20,6 @@ buildGoModule {
 
   meta = with lib; {
     description = ''Generate "if err != nil {" block'';
-    mainProgram = "iferr";
     homepage = "https://github.com/koron/iferr";
     license = licenses.mit;
     maintainers = with maintainers; [ kalbasit ];
