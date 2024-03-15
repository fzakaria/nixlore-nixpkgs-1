From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastly: 10.8.5 -> 10.8.7
Date: Fri, 15 Mar 2024 16:57:57 +0000
Message-ID: <296196.patch.5f9b1cadd617@nixpkgs.nixlore.dev>
In-Reply-To: <296196@nixpkgs.nixlore.dev>
References: <296196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296196/commits/5f9b1cadd617ee212109498ffcc9937f9c374a50
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/fastly/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/fastly/default.nix b/pkgs/misc/fastly/default.nix
index 9376fc070162..bbea37be0fc9 100644
--- a/pkgs/misc/fastly/default.nix
+++ b/pkgs/misc/fastly/default.nix
@@ -10,13 +10,13 @@
 
 buildGoModule rec {
   pname = "fastly";
-  version = "10.8.5";
+  version = "10.8.7";
 
   src = fetchFromGitHub {
     owner = "fastly";
     repo = "cli";
     rev = "refs/tags/v${version}";
-    hash = "sha256-OzJWDdGPgJ4Af8Pe5YE7i7DQyvcw/YjjCrptjhH64cg=";
+    hash = "sha256-+pWnz/77BzBWXAqSh4MU4ZD9fgOxrkGkIWgXz1jrreU=";
     # The git commit is part of the `fastly version` original output;
     # leave that output the same in nixpkgs. Use the `.git` directory
     # to retrieve the commit SHA, and remove the directory afterwards,
@@ -33,7 +33,7 @@ buildGoModule rec {
     "cmd/fastly"
   ];
 
-  vendorHash = "sha256-raoWG+qFeDD5BKbbWq0NdBEL8ts6TsgBp/MnBzco27g=";
+  vendorHash = "sha256-duI9AeYrR8cIZDZrlAoFiWHHdylXO3FpmFuP0w2mUus=";
 
   nativeBuildInputs = [
     installShellFiles
