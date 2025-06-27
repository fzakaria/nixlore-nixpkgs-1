From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trgui-ng: 1.4.0-unstable-2025-05-18 -> 1.4.0
Date: Fri, 27 Jun 2025 19:04:19 +0000
Message-ID: <420611.patch.11e61da34953@nixpkgs.nixlore.dev>
In-Reply-To: <420611@nixpkgs.nixlore.dev>
References: <420611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420611/commits/11e61da34953ef8b16219fd6acc29773ca8f7911
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trgui-ng/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/trgui-ng/package.nix b/pkgs/by-name/tr/trgui-ng/package.nix
index 8c36115b2c44..5ddba746fd51 100644
--- a/pkgs/by-name/tr/trgui-ng/package.nix
+++ b/pkgs/by-name/tr/trgui-ng/package.nix
@@ -15,7 +15,7 @@
   webkitgtk_4_1,
 }:
 let
-  version = "1.4.0-unstable-2025-05-18";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "openscopeproject";
