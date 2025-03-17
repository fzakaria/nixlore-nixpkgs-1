From: "TrollMii" <140972023+TrollMii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/36] Update pkgs/by-name/is/isobiscuit/package.nix
Date: Mon, 17 Mar 2025 13:58:26 +0000
Message-ID: <390678.patch.a2274f541283@nixpkgs.nixlore.dev>
In-Reply-To: <390678@nixpkgs.nixlore.dev>
References: <390678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390678/commits/a2274f541283adc6d6b272b882f51db0b495ea3b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/by-name/is/isobiscuit/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/is/isobiscuit/package.nix b/pkgs/by-name/is/isobiscuit/package.nix
index efae2b9576ca..16c739ab8c14 100644
--- a/pkgs/by-name/is/isobiscuit/package.nix
+++ b/pkgs/by-name/is/isobiscuit/package.nix
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     hatchling
   ];
 
-  propagatedBuildInputs = with python3Packages; [
+  dependencies = with python3Packages; [
     requests
     pyyaml
     colorama
