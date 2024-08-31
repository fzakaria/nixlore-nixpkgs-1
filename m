From: "jh-devv" <jesper.halenius@jh-devv.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] stardrop: remove callPackage calls
Date: Sat, 31 Aug 2024 17:57:07 +0000
Message-ID: <338661.patch.b301e6bbdbfd@nixpkgs.nixlore.dev>
In-Reply-To: <338661@nixpkgs.nixlore.dev>
References: <338661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338661/commits/b301e6bbdbfdbcd59b3293120586fb035ce5ba19
X-GitHub-Login: sofiedotcafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6dfb1e0fc520..b005d902b096 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12743,8 +12743,6 @@ with pkgs;
 
   sqls = callPackage ../applications/misc/sqls { };
 
-  stardrop = callPackage ../by-name/st/stardrop/package.nix { };
-
   stdman = callPackage ../data/documentation/stdman { };
 
   stderred = callPackage ../tools/misc/stderred { };
