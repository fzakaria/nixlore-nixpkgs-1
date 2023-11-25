From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bundix: fix license attribute
Date: Sat, 25 Nov 2023 12:18:11 +0000
Message-ID: <269868.patch.a86ecf3af8f0@nixpkgs.nixlore.dev>
In-Reply-To: <269868@nixpkgs.nixlore.dev>
References: <269868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269868/commits/a86ecf3af8f01bb6f17bc955d9484099d892a7cd
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
