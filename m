From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] alt-tab-macos: add maintainer donteatoreo
Date: Fri, 17 May 2024 14:55:30 +0000
Message-ID: <312457.patch.f65c4c46149c@nixpkgs.nixlore.dev>
In-Reply-To: <312457@nixpkgs.nixlore.dev>
References: <312457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312457/commits/f65c4c46149c9f7cb162b354a0100b546eb76d94
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 13929eb1a6a1a48dd84171249bb7aee004a1a149)
---
 pkgs/by-name/al/alt-tab-macos/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/al/alt-tab-macos/package.nix b/pkgs/by-name/al/alt-tab-macos/package.nix
index 84cc705dd5b9..047f61597dea 100644
--- a/pkgs/by-name/al/alt-tab-macos/package.nix
+++ b/pkgs/by-name/al/alt-tab-macos/package.nix
@@ -41,6 +41,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     maintainers = with maintainers; [
       emilytrau
       Enzime
+      donteatoreo
     ];
     platforms = platforms.darwin;
   };
