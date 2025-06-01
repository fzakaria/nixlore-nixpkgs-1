From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mangojuice: 0.8.4 -> 0.8.5
Date: Sun, 01 Jun 2025 09:34:12 +0000
Message-ID: <412886.patch.f2a36c4cd05b@nixpkgs.nixlore.dev>
In-Reply-To: <412886@nixpkgs.nixlore.dev>
References: <412886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412886/commits/f2a36c4cd05bc94ef8aa59391933e06400aced4c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/radiolamp/mangojuice/compare/0.8.4...0.8.5

Changelog: https://github.com/radiolamp/mangojuice/releases/tag/0.8.5
(cherry picked from commit 1a8b7d8e1a8dec6947495b593fb4bf0a8756bfdf)
---
 pkgs/by-name/ma/mangojuice/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mangojuice/package.nix b/pkgs/by-name/ma/mangojuice/package.nix
index 24e11a5329f2..f11a268a7a99 100644
--- a/pkgs/by-name/ma/mangojuice/package.nix
+++ b/pkgs/by-name/ma/mangojuice/package.nix
@@ -25,13 +25,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "mangojuice";
-  version = "0.8.4";
+  version = "0.8.5";
 
   src = fetchFromGitHub {
     owner = "radiolamp";
     repo = "mangojuice";
     tag = finalAttrs.version;
-    hash = "sha256-LsXTzPSDELw1SKTDtgOMQe1FOPwdVft7VFacE4WezNQ=";
+    hash = "sha256-pqtzNJBMoKbF48JoIrbcJX78S+e3tb+otiG85YbBKYk=";
   };
 
   patches = [
