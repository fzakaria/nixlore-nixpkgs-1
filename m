From: "js6pak" <me@6pak.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-branchstack: change buildInputs to propagatedBuildInputs
Date: Sun, 13 Oct 2024 23:34:49 +0000
Message-ID: <348381.patch.7559bbb74d64@nixpkgs.nixlore.dev>
In-Reply-To: <348381@nixpkgs.nixlore.dev>
References: <348381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348381/commits/7559bbb74d64f3a0c8cef781ad18383cceafddb4
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/version-management/git-branchstack/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/git-branchstack/default.nix b/pkgs/applications/version-management/git-branchstack/default.nix
index b536642cbf55..fd6d2884b030 100644
--- a/pkgs/applications/version-management/git-branchstack/default.nix
+++ b/pkgs/applications/version-management/git-branchstack/default.nix
@@ -13,7 +13,7 @@ buildPythonApplication rec {
     hash = "sha256-gja93LOcVCQ6l+Cygvsm+3uomvxtvUl6t23GIb/tKyQ=";
   };
 
-  buildInputs = [
+  propagatedBuildInputs = [
     git-revise
   ];
 
