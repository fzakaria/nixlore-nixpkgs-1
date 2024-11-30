From: "stnley" <64174376+stnley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove stnley
Date: Sat, 30 Nov 2024 01:23:31 +0000
Message-ID: <360275.patch.6394be51d20a@nixpkgs.nixlore.dev>
In-Reply-To: <360275@nixpkgs.nixlore.dev>
References: <360275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360275/commits/6394be51d20ab357bad94de01160d4a6341bcc8c
X-GitHub-Login: stnley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                   | 6 ------
 pkgs/by-name/em/emmet-language-server/package.nix | 2 +-
 2 files changed, 1 insertion(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6db53e64e92c..5c5ab2e3b9aa 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -21203,12 +21203,6 @@
     githubId = 1694705;
     name = "Sam Stites";
   };
-  stnley = {
-    email = "michael@stnley.io";
-    github = "stnley";
-    githubId = 64174376;
-    name = "Michael Stanley";
-  };
   strager = {
     email = "strager.nds@gmail.com";
     github = "strager";
diff --git a/pkgs/by-name/em/emmet-language-server/package.nix b/pkgs/by-name/em/emmet-language-server/package.nix
index bd7c142c6115..a41d6e24dea4 100644
--- a/pkgs/by-name/em/emmet-language-server/package.nix
+++ b/pkgs/by-name/em/emmet-language-server/package.nix
@@ -27,7 +27,7 @@ buildNpmPackage rec {
     homepage = "https://github.com/olrtg/emmet-language-server";
     changelog = "https://github.com/olrtg/emmet-language-server/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ stnley ];
+    maintainers = [ ];
     mainProgram = "emmet-language-server";
   };
 }
