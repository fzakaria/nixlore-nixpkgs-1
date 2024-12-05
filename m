From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] scarab: avoid rebuild after `meta` changes
Date: Thu, 05 Dec 2024 14:05:46 +0000
Message-ID: <362089.patch.24c96647b030@nixpkgs.nixlore.dev>
In-Reply-To: <362089@nixpkgs.nixlore.dev>
References: <362089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362089/commits/24c96647b030fc798b8b9934d6471e39b361a725
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 492818a9e38eaf31238656b171056ceb8fcf02ee)
---
 pkgs/by-name/sc/scarab/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/scarab/package.nix b/pkgs/by-name/sc/scarab/package.nix
index 58aea58e3e03..dac80b14f84f 100644
--- a/pkgs/by-name/sc/scarab/package.nix
+++ b/pkgs/by-name/sc/scarab/package.nix
@@ -61,7 +61,7 @@ buildDotnetModule rec {
       name = "scarab";
       exec = "Scarab";
       icon = "scarab";
-      comment = meta.description;
+      comment = "Hollow Knight mod installer and manager";
       type = "Application";
       categories = [ "Game" ];
     })
