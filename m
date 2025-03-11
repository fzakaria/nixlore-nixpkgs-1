From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop rexim
Date: Tue, 11 Mar 2025 10:44:49 +0000
Message-ID: <388950.patch.101a7a048a0f@nixpkgs.nixlore.dev>
In-Reply-To: <388950@nixpkgs.nixlore.dev>
References: <388950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388950/commits/101a7a048a0fe86c01f04adebe51040f2f7dfcc9
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hasn't been active for 6 years.
---
 maintainers/maintainer-list.nix         | 6 ------
 pkgs/by-name/ch/chatterino2/package.nix | 1 -
 2 files changed, 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 59cf754af9dc..20ca07ed7c22 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19944,12 +19944,6 @@
     githubId = 22803888;
     name = "Lu Hongxu";
   };
-  rexim = {
-    email = "reximkut@gmail.com";
-    github = "rexim";
-    githubId = 165283;
-    name = "Alexey Kutepov";
-  };
   rexxDigital = {
     email = "joellarssonpriv@gmail.com";
     github = "rexxDigital";
diff --git a/pkgs/by-name/ch/chatterino2/package.nix b/pkgs/by-name/ch/chatterino2/package.nix
index 7e4c4f6f7bbe..cd22b02ec183 100644
--- a/pkgs/by-name/ch/chatterino2/package.nix
+++ b/pkgs/by-name/ch/chatterino2/package.nix
@@ -41,7 +41,6 @@
         license = lib.licenses.mit;
         platforms = lib.platforms.unix;
         maintainers = with lib.maintainers; [
-          rexim
           supa
           marie
         ];
