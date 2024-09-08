From: =?utf-8?q?Lo=C3=AFc_Reynier?= <loic@loicreynier.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-notify: 0-unstable-2024-04-24 -> 0-unstable-2024-08-01
Date: Sun, 08 Sep 2024 14:00:08 +0000
Message-ID: <340520.patch.a581f86b1064@nixpkgs.nixlore.dev>
In-Reply-To: <340520@nixpkgs.nixlore.dev>
References: <340520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340520/commits/a581f86b106457cce7041b9ad300c473ef3ca007
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh-notify/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/gh-notify/package.nix b/pkgs/by-name/gh/gh-notify/package.nix
index 402d409e6cae..891b8843c926 100644
--- a/pkgs/by-name/gh/gh-notify/package.nix
+++ b/pkgs/by-name/gh/gh-notify/package.nix
@@ -23,13 +23,13 @@ let
 in
 stdenvNoCC.mkDerivation {
   pname = "gh-notify";
-  version = "0-unstable-2024-04-24";
+  version = "0-unstable-2024-08-01";
 
   src = fetchFromGitHub {
     owner = "meiji163";
     repo = "gh-notify";
-    rev = "5c2db4cffe39f312d25979dc366f2bc219def9a2";
-    hash = "sha256-AgpNjeRz0RHf8D3ib7x1zixBxh32UUZJleub5W/suuM=";
+    rev = "556df2eecdc0f838244a012759da0b76bcfeb2e7";
+    hash = "sha256-WKv/1AW8wtl7kQ3PE7g2N0ELvdHtons7pYb0K8wsfWg=";
   };
 
   nativeBuildInputs = [
