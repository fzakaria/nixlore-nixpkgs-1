From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitea: drop myself (ma27) from maintainer list
Date: Sat, 04 Jan 2025 13:42:37 +0000
Message-ID: <370853.patch.d9452609f496@nixpkgs.nixlore.dev>
In-Reply-To: <370853@nixpkgs.nixlore.dev>
References: <370853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370853/commits/d9452609f4966dda483b85fa0ae2264d4d4e06bb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently learned about the way, individuals from the Gitea community
(and company apparently) treat the Forgejo people. Personally, I think
this is entirely inappropriate. I hereby retract my maintainership
since I don't want to support this project with packaging work any
longer.

Luckily, there's a viable alternative available.

[1] https://codeberg.org/forgejo/discussions/issues/251

(cherry picked from commit d1e24caf355d0d875f5fe1db76959ec35e6aedaa)
---
 nixos/tests/gitea.nix             | 1 -
 pkgs/by-name/gi/gitea/package.nix | 1 -
 2 files changed, 2 deletions(-)

diff --git a/nixos/tests/gitea.nix b/nixos/tests/gitea.nix
index 255ff3485e5a..eb16c4742993 100644
--- a/nixos/tests/gitea.nix
+++ b/nixos/tests/gitea.nix
@@ -36,7 +36,6 @@ let
       meta.maintainers = with maintainers; [
         aanderse
         kolaente
-        ma27
       ];
 
       nodes = {
diff --git a/pkgs/by-name/gi/gitea/package.nix b/pkgs/by-name/gi/gitea/package.nix
index fe7e7d28f413..ba555085083f 100644
--- a/pkgs/by-name/gi/gitea/package.nix
+++ b/pkgs/by-name/gi/gitea/package.nix
@@ -112,7 +112,6 @@ buildGoModule rec {
     homepage = "https://about.gitea.com";
     license = licenses.mit;
     maintainers = with maintainers; [
-      ma27
       techknowlogick
       SuperSandro2000
     ];
