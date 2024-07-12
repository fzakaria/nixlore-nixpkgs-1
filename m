From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] itsycal: add meta.changelog
Date: Fri, 12 Jul 2024 18:53:28 +0000
Message-ID: <326625.patch.50b5fca395e7@nixpkgs.nixlore.dev>
In-Reply-To: <326625@nixpkgs.nixlore.dev>
References: <326625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326625/commits/50b5fca395e74700659ba8b4c0478ce9ae02cf08
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8fd089e50157d290ad69b56034871d80458a6834)
---
 pkgs/by-name/it/itsycal/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/it/itsycal/package.nix b/pkgs/by-name/it/itsycal/package.nix
index 533b490f84bf..af8fe5c042cf 100644
--- a/pkgs/by-name/it/itsycal/package.nix
+++ b/pkgs/by-name/it/itsycal/package.nix
@@ -23,6 +23,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   meta = {
+    changelog = "https://www.mowglii.com/itsycal/versionhistory.html";
     description = "Itsycal is a tiny menu bar calendar";
     homepage = "https://www.mowglii.com/itsycal/";
     license = lib.licenses.mit;
