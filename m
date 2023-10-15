From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] ddclient: update maintainers: SuperSandro2000 -> bjornfor
Date: Sun, 15 Oct 2023 16:01:54 +0000
Message-ID: <261241.patch.c2c8e682e487@nixpkgs.nixlore.dev>
In-Reply-To: <261241@nixpkgs.nixlore.dev>
References: <261241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261241/commits/c2c8e682e487bc087e6d7017042a9497ade0d0ea
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SuperSandro2000 doesn't want to maintain this anymore, as per
commit d35df28f65208764f6f94ba330c98615d95b934c
("ddclient: remove package and module on upstream maintainer request").
---
 pkgs/tools/networking/ddclient/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/ddclient/default.nix b/pkgs/tools/networking/ddclient/default.nix
index b39af1930100..c56629a9b741 100644
--- a/pkgs/tools/networking/ddclient/default.nix
+++ b/pkgs/tools/networking/ddclient/default.nix
@@ -40,6 +40,6 @@ perlPackages.buildPerlPackage rec {
     homepage = "https://ddclient.net/";
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ SuperSandro2000 ];
+    maintainers = with maintainers; [ bjornfor ];
   };
 }
