From: "Connor Brewster" <cbrewster@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/he/hermitcli/package.nix
Date: Thu, 08 Feb 2024 22:10:47 +0000
Message-ID: <287322.patch.b877cf77e1f2@nixpkgs.nixlore.dev>
In-Reply-To: <287322@nixpkgs.nixlore.dev>
References: <287322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287322/commits/b877cf77e1f2236026fdc82c68af8a3c88e3573a
X-GitHub-Login: cbrewster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/by-name/he/hermitcli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/hermitcli/package.nix b/pkgs/by-name/he/hermitcli/package.nix
index c977f07fe836..02437daec92e 100644
--- a/pkgs/by-name/he/hermitcli/package.nix
+++ b/pkgs/by-name/he/hermitcli/package.nix
@@ -25,7 +25,7 @@ buildGoModule rec {
 
   meta = with lib; {
     homepage = "https://cashapp.github.io/hermit";
-    description = "Hermit manages isolated, self-bootstrapping sets of tools in software projects.";
+    description = "Manages isolated, self-bootstrapping sets of tools in software projects.";
     license = licenses.asl20;
     maintainers = with maintainers; [ cbrewster ];
     platforms = platforms.unix;
