From: "mg95" <66237187+themg95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fix formatting
Date: Fri, 27 Sep 2024 08:34:53 +0000
Message-ID: <344837.patch.8c0206ba7fa0@nixpkgs.nixlore.dev>
In-Reply-To: <344837@nixpkgs.nixlore.dev>
References: <344837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344837/commits/8c0206ba7fa08ab6495cc2c967d72f7d61ac0d50
X-GitHub-Login: themg95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Bot_wxt1221 <3264117476@qq.com>
---
 pkgs/by-name/sp/spotube/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/sp/spotube/package.nix b/pkgs/by-name/sp/spotube/package.nix
index 3a065c1e995c..fc9d01f70856 100644
--- a/pkgs/by-name/sp/spotube/package.nix
+++ b/pkgs/by-name/sp/spotube/package.nix
@@ -80,7 +80,6 @@ let
   hash =
     if stdenv.isAarch64 then
       "sha256-s7wrt/7whAvaF0m15bxqhd6g8I7E+tRYLJYrHpTaiwc="
-
     else
       "sha256-R/yHXx29T/7NNc1L1AmevzXp1k98qnmvOEd3cfSlJuA=";
 
