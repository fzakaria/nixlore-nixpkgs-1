From: "kraanzu" <kraanzu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add maintainer for `dooit`
Date: Thu, 26 Sep 2024 02:34:45 +0000
Message-ID: <344557.patch.9f9a878fe648@nixpkgs.nixlore.dev>
In-Reply-To: <344557@nixpkgs.nixlore.dev>
References: <344557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344557/commits/9f9a878fe6481b5183966b68f53df0407159a9fc
X-GitHub-Login: kraanzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dooit/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/do/dooit/package.nix b/pkgs/by-name/do/dooit/package.nix
index b55e7481e559..6e7fb8be5d70 100644
--- a/pkgs/by-name/do/dooit/package.nix
+++ b/pkgs/by-name/do/dooit/package.nix
@@ -57,6 +57,7 @@ python3.pkgs.buildPythonApplication rec {
     maintainers = with maintainers; [
       khaneliman
       wesleyjrz
+      kraanzu
     ];
     mainProgram = "dooit";
   };
