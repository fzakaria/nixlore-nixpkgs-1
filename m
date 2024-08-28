From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] julia_110: 1.10.4 -> 1.10.5
Date: Wed, 28 Aug 2024 18:41:33 +0000
Message-ID: <337997.patch.308093ff17fb@nixpkgs.nixlore.dev>
In-Reply-To: <337997@nixpkgs.nixlore.dev>
References: <337997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337997/commits/308093ff17fbf21c9a789ca8bdf8716c1d7a619c
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/julia/default.nix b/pkgs/development/compilers/julia/default.nix
index becbd64ea55b..1bd63129639e 100644
--- a/pkgs/development/compilers/julia/default.nix
+++ b/pkgs/development/compilers/julia/default.nix
@@ -50,8 +50,8 @@ in
     { });
   julia_110 = wrapJulia (callPackage
     (import ./generic.nix {
-      version = "1.10.4";
-      hash = "sha256-8y5Sd/XYKmOCSILN6/rBWBmbuEgUw8AZo/7MNgFYYZE=";
+      version = "1.10.5";
+      hash = "sha256-X8lBWbh/NNGL9EoalA5Z9Ay+q5Mb/cDEdjIDu7aZUmA=";
       patches = [
         ./patches/1.10/0002-skip-failing-and-flaky-tests.patch
       ];
