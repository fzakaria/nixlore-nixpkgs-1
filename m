From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ubports-click: add missing dependency on chardet
Date: Sat, 01 Mar 2025 19:58:44 +0000
Message-ID: <386190.patch.a9b96f5dce9c@nixpkgs.nixlore.dev>
In-Reply-To: <386190@nixpkgs.nixlore.dev>
References: <386190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386190/commits/a9b96f5dce9c167c5660c71cb91eff3aaeb5d3ed
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ub/ubports-click/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ub/ubports-click/package.nix b/pkgs/by-name/ub/ubports-click/package.nix
index c6597596e206..344d1678942c 100644
--- a/pkgs/by-name/ub/ubports-click/package.nix
+++ b/pkgs/by-name/ub/ubports-click/package.nix
@@ -89,6 +89,7 @@ let
 
     propagatedBuildInputs = with python3Packages; [
       python-debian
+      chardet
       pygobject3
       setuptools
     ];
