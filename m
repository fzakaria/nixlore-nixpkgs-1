From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] teamviewer: 15.81.5 -> 15.82.6
Date: Sat, 12 Dec 2026 15:30:06 +0000
Message-ID: <601402.patch.f8c12ec3db61@nixpkgs.nixlore.dev>
In-Reply-To: <601402@nixpkgs.nixlore.dev>
References: <601402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601402/commits/f8c12ec3db618034984b9c3eff62ef55f87960c9
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b30a45177a7be6837cb480a6920fd0efe3e33621)

Assisted-By: OpenAI GPT-6.2 Sol in omp/19.4.11
---
 pkgs/by-name/te/teamviewer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/teamviewer/package.nix b/pkgs/by-name/te/teamviewer/package.nix
index 2ec51d71b680..3ebcd4c84c2a 100644
--- a/pkgs/by-name/te/teamviewer/package.nix
+++ b/pkgs/by-name/te/teamviewer/package.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     "out"
     "dev"
   ];
-  version = "15.81.5";
+  version = "15.82.6";
 
   src =
     let
@@ -39,11 +39,11 @@ stdenv.mkDerivation (finalAttrs: {
     {
       x86_64-linux = fetchurl {
         url = "${base_url}/teamviewer_${finalAttrs.version}_amd64.deb";
-        hash = "sha256-Wf0MmfOi5ryXWGOpqenZUu3kmQgJCaqt/fE6Z/brMeI=";
+        hash = "sha256-e4SVSyiOqRXcROnQUGrrcMYqFsG3uRnNGFqxHF8zRRI=";
       };
       aarch64-linux = fetchurl {
         url = "${base_url}/teamviewer_${finalAttrs.version}_arm64.deb";
-        hash = "sha256-eut46sFd/c/3RxsTJ1MHMGKIqJNSO0BD4uTYkayOoOE=";
+        hash = "sha256-o92OwxdK+CuKxm3zY15rXg29wZLxfAYWCP+UhAH6LMY=";
       };
     }
     .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
