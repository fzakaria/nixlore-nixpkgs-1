From: "kraanzu" <kraanzu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dooit: add maintainer kraanzu
Date: Sun, 29 Sep 2024 06:12:06 +0000
Message-ID: <345234.patch.bc01328c5754@nixpkgs.nixlore.dev>
In-Reply-To: <345234@nixpkgs.nixlore.dev>
References: <345234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345234/commits/bc01328c5754e59bbe88e6c8996a4464229a7910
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
