From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] consul: 1.18.4 -> 1.18.5
Date: Sat, 02 Nov 2024 21:53:58 +0000
Message-ID: <353226.patch.e8a977c015fc@nixpkgs.nixlore.dev>
In-Reply-To: <353226@nixpkgs.nixlore.dev>
References: <353226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353226/commits/e8a977c015fcd17710ce2b0009cf2c93a8d4fa95
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/consul/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/consul/package.nix b/pkgs/by-name/co/consul/package.nix
index 3f4a0cc260e6..9276a671c792 100644
--- a/pkgs/by-name/co/consul/package.nix
+++ b/pkgs/by-name/co/consul/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule rec {
   pname = "consul";
-  version = "1.18.4";
+  version = "1.18.5";
 
   # Note: Currently only release tags are supported, because they have the Consul UI
   # vendored. See
@@ -22,7 +22,7 @@ buildGoModule rec {
     owner = "hashicorp";
     repo = pname;
     rev = "refs/tags/ent-changelog-${version}";
-    hash = "sha256-LoJFRVzhPBAhVfCuApCw3N1ULQ1OO2oAcKNG+1GLPZw=";
+    hash = "sha256-Q2KMQWuBEzEdSfzjD2JUOqTeSu6qJbu3mHwweaSKOio=";
   };
 
   # This corresponds to paths with package main - normally unneeded but consul
@@ -32,7 +32,7 @@ buildGoModule rec {
     "connect/certgen"
   ];
 
-  vendorHash = "sha256-hdPeqYnTUO+WjVt1a9NIwvKOwF7QcvCqaA2mCdLzEm8=";
+  vendorHash = "sha256-NhpCUbSw2yGwTl5XgKjRrIhP3vihvxKMHZpw3/lIXdo=";
 
   postPatch = ''
     # override dev version from release tag
