From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] g-ls: 0.30.0 -> 0.31.0
Date: Thu, 10 Jul 2025 21:18:21 +0000
Message-ID: <424154.patch.fda9a5f9e341@nixpkgs.nixlore.dev>
In-Reply-To: <424154@nixpkgs.nixlore.dev>
References: <424154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424154/commits/fda9a5f9e34131008ca8e8b9d33f688edec58c07
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/g-/g-ls/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/g-/g-ls/package.nix b/pkgs/by-name/g-/g-ls/package.nix
index bea5ed3e1b43..77a3664dd896 100644
--- a/pkgs/by-name/g-/g-ls/package.nix
+++ b/pkgs/by-name/g-/g-ls/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule rec {
   pname = "g-ls";
-  version = "0.30.0";
+  version = "0.31.0";
 
   src = fetchFromGitHub {
     owner = "Equationzhao";
     repo = "g";
     tag = "v${version}";
-    hash = "sha256-OaYWorybwUxG452b0vEKwryxmRaNTQ5xDWe9GmEWuGE=";
+    hash = "sha256-cHB9oW4vF00hvhZ7KNY5TUjIjLjEoiJb/psMSq+kSHU=";
   };
 
-  vendorHash = "sha256-E/4iB1apLCOEtijCZymObz0Zjlf0+dQC37ALSbl1tr0=";
+  vendorHash = "sha256-5ksa0AJ7JbQPzBypDDMUvnXtIeXNEm9zKL5JetHWnrs=";
 
   subPackages = [ "." ];
 
