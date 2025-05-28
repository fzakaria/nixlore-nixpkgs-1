From: "Maxwell Rupp" <gig@gignsky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/28] maintainers: add gignsky to neofetch
Date: Wed, 28 May 2025 15:48:47 +0000
Message-ID: <411780.patch.53250fe0739d@nixpkgs.nixlore.dev>
In-Reply-To: <411780@nixpkgs.nixlore.dev>
References: <411780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411780/commits/53250fe0739de3fc0175814308f4d7bcdad14dca
X-GitHub-Login: gignsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added myself as a maintainer for neofetch as it is a upstream dependancy
of my current nufetch project
---
 pkgs/by-name/ne/neofetch/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/neofetch/package.nix b/pkgs/by-name/ne/neofetch/package.nix
index 62d70f751447..e2aa6992127e 100644
--- a/pkgs/by-name/ne/neofetch/package.nix
+++ b/pkgs/by-name/ne/neofetch/package.nix
@@ -70,7 +70,10 @@ stdenvNoCC.mkDerivation {
     homepage = "https://github.com/dylanaraps/neofetch";
     license = licenses.mit;
     platforms = platforms.all;
-    maintainers = with maintainers; [ konimex ];
+    maintainers = with maintainers; [
+      konimex
+      gignsky
+    ];
     mainProgram = "neofetch";
   };
 }
