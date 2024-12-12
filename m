From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] carbon-now-cli: 2.0.0 -> 2.1.0
Date: Thu, 12 Dec 2024 12:45:32 +0000
Message-ID: <364583.patch.7956dbb8bc30@nixpkgs.nixlore.dev>
In-Reply-To: <364583@nixpkgs.nixlore.dev>
References: <364583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364583/commits/7956dbb8bc3008f30eb33b0fd50434047ed7bcb5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/carbon-now-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/carbon-now-cli/package.nix b/pkgs/by-name/ca/carbon-now-cli/package.nix
index bb6ea656a022..d391128c56b2 100644
--- a/pkgs/by-name/ca/carbon-now-cli/package.nix
+++ b/pkgs/by-name/ca/carbon-now-cli/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "carbon-now-cli";
-  version = "2.0.0";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "mixn";
     repo = "carbon-now-cli";
     rev = "v${version}";
-    hash = "sha256-2fqZdPkVM3qBZKacBv9dX99Q9WnM5m7OpChG2n1TnXg=";
+    hash = "sha256-J7H1oofgosFGxoHzcx+UxaRbqGwqrmk6MYmMISpNB6w=";
   };
 
-  npmDepsHash = "sha256-UgrgnaA+GXRQT3dtAoMq6tsZZ2gV1CQNoYG58IuSZUM=";
+  npmDepsHash = "sha256-/YWsk+GNfudSG0Rof1eCXeoK6dfyzzQqvWBLkpfahE0=";
 
   postPatch = ''
     substituteInPlace package.json \
