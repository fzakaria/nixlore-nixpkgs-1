From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree: 2.1.3 -> 2.2.0
Date: Mon, 25 Nov 2024 03:50:49 +0000
Message-ID: <358881.patch.3b516a06ff82@nixpkgs.nixlore.dev>
In-Reply-To: <358881@nixpkgs.nixlore.dev>
References: <358881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358881/commits/3b516a06ff8287aa7cebd6128152705267bb520e
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/OldManProgrammer/unix-tree/-/compare/2.1.3...2.2.0
---
 pkgs/by-name/tr/tree/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tree/package.nix b/pkgs/by-name/tr/tree/package.nix
index fbd0f08d110a..ef98b364fc0f 100644
--- a/pkgs/by-name/tr/tree/package.nix
+++ b/pkgs/by-name/tr/tree/package.nix
@@ -18,13 +18,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "tree";
-  version = "2.1.3";
+  version = "2.2.0";
 
   src = fetchFromGitLab {
     owner = "OldManProgrammer";
     repo = "unix-tree";
     rev = version;
-    hash = "sha256-Adc/BLKIzwjJztNxF4scmnsufoc/++x1F1IaobMn1rc=";
+    hash = "sha256-dRcQ4A5jWNwvxoGZzDIpdi2eAw3yTvz6zXsKciEwU2c=";
   };
 
   preConfigure = ''
@@ -32,7 +32,6 @@ stdenv.mkDerivation rec {
   '';
 
   makeFlags = [
-    "CC=${stdenv.cc.targetPrefix}cc"
     "PREFIX=${placeholder "out"}"
   ];
 
