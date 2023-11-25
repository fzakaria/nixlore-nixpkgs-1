From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bundix: fix license attribute
Date: Sat, 25 Nov 2023 14:13:52 +0000
Message-ID: <269901.patch.c15c0ffb0c51@nixpkgs.nixlore.dev>
In-Reply-To: <269901@nixpkgs.nixlore.dev>
References: <269901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269901/commits/c15c0ffb0c51a25363997f76cad53f1020e86be5
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a86ecf3af8f01bb6f17bc955d9484099d892a7cd)
---
 pkgs/development/ruby-modules/bundix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ruby-modules/bundix/default.nix b/pkgs/development/ruby-modules/bundix/default.nix
index 36e453b9f7e6..82dcca4e71a8 100644
--- a/pkgs/development/ruby-modules/bundix/default.nix
+++ b/pkgs/development/ruby-modules/bundix/default.nix
@@ -42,7 +42,7 @@ buildRubyGem rec {
       dependencies of a ruby package.
     '';
     homepage = "https://github.com/manveru/bundix";
-    license = "MIT";
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ manveru marsam zimbatm ];
     platforms = lib.platforms.all;
   };
