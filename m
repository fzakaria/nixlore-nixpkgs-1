From: "Ksenia Portu" <ksenia.portu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] Update pkgs/development/python-modules/kiui/default.nix
Date: Fri, 19 Apr 2024 15:06:15 +0000
Message-ID: <305326.patch.796da79805b6@nixpkgs.nixlore.dev>
In-Reply-To: <305326@nixpkgs.nixlore.dev>
References: <305326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305326/commits/796da79805b6846207a26bffb7c69d0cc4dd28a1
X-GitHub-Login: ksenia-portu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Pol Dellaiera <pol.dellaiera@protonmail.com>
---
 pkgs/development/python-modules/kiui/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/kiui/default.nix b/pkgs/development/python-modules/kiui/default.nix
index d3e42f247f6a..5cce18206c68 100644
--- a/pkgs/development/python-modules/kiui/default.nix
+++ b/pkgs/development/python-modules/kiui/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "ashawkey";
     repo = "kiuikit";
     rev = "refs/tags/${version}";
-    hash = "sha256-ubxi7Ri+VYG0cCrKtgzAp7g8JG74i3SAo7no7CYjNVk="; # SHA256 hash of the source
+    hash = "sha256-ubxi7Ri+VYG0cCrKtgzAp7g8JG74i3SAo7no7CYjNVk=";
   };
 
   nativeBuildInputs = [
