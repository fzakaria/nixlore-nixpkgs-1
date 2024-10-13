From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] git-branchstack: buildInputs -> dependencies
Date: Sun, 13 Oct 2024 17:32:52 +0000
Message-ID: <348315.patch.40e18f211ee6@nixpkgs.nixlore.dev>
In-Reply-To: <348315@nixpkgs.nixlore.dev>
References: <348315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348315/commits/40e18f211ee665779322215850066f91dbf6308d
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to new Python packaging guidelines.

Co-authored-by: js6pak <me@6pak.dev>
---
 pkgs/by-name/gi/git-branchstack/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-branchstack/package.nix b/pkgs/by-name/gi/git-branchstack/package.nix
index e70814e9e852..e0cdfaa884df 100644
--- a/pkgs/by-name/gi/git-branchstack/package.nix
+++ b/pkgs/by-name/gi/git-branchstack/package.nix
@@ -15,7 +15,7 @@ let
       hash = "sha256-gja93LOcVCQ6l+Cygvsm+3uomvxtvUl6t23GIb/tKyQ=";
     };
 
-    buildInputs = with python3Packages; [
+    dependencies = with python3Packages; [
       git-revise
     ];
 
