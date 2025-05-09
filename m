From: "Ava Gordon" <avagordon01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove old maintainer
Date: Fri, 09 May 2025 16:18:59 +0000
Message-ID: <405635.patch.7e78cfc77a2e@nixpkgs.nixlore.dev>
In-Reply-To: <405635@nixpkgs.nixlore.dev>
References: <405635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405635/commits/7e78cfc77a2e11cca6075ff0fa75e8802f114dee
X-GitHub-Login: avagordon01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     | 6 ------
 pkgs/by-name/yo/yojimbo/package.nix | 2 +-
 2 files changed, 1 insertion(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4db5037b957c..5b2421139d61 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18552,12 +18552,6 @@
     githubId = 16345849;
     name = "Parthiv Seetharaman";
   };
-  paddygord = {
-    email = "pgpatrickgordon@gmail.com";
-    github = "avagordon01";
-    githubId = 10776658;
-    name = "Patrick Gordon";
-  };
   paepcke = {
     email = "git@paepcke.de";
     github = "paepckehh";
diff --git a/pkgs/by-name/yo/yojimbo/package.nix b/pkgs/by-name/yo/yojimbo/package.nix
index 287de4a052bc..ce32f0bd82ea 100644
--- a/pkgs/by-name/yo/yojimbo/package.nix
+++ b/pkgs/by-name/yo/yojimbo/package.nix
@@ -61,6 +61,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/mas-bandwidth/yojimbo";
     license = licenses.bsd3;
     platforms = platforms.x86_64;
-    maintainers = with maintainers; [ paddygord ];
+    maintainers = with maintainers; [ ];
   };
 })
