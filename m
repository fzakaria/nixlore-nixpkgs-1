From: "omega-800" <gshevoroshkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] deployer: fix build by changing vendorHash
Date: Sat, 23 Nov 2024 11:14:45 +0000
Message-ID: <358395.patch.ea9f234f68b1@nixpkgs.nixlore.dev>
In-Reply-To: <358395@nixpkgs.nixlore.dev>
References: <358395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358395/commits/ea9f234f68b186198b8154b2832eafb833a617a1
X-GitHub-Login: omega-800
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/deployer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/php-packages/deployer/default.nix b/pkgs/development/php-packages/deployer/default.nix
index b0065f7674eb..9d492ac04791 100644
--- a/pkgs/development/php-packages/deployer/default.nix
+++ b/pkgs/development/php-packages/deployer/default.nix
@@ -15,7 +15,7 @@ php.buildComposerProject2 (finalAttrs: {
     hash = "sha256-nSrW4o0Tb8H056AAjjMzbsAVvWY2z1pdWmPFZDpDr1k=";
   };
 
-  vendorHash = "sha256-pUZoQV1CVErnsSu6jVNOJROqBZZ4xymKXm25GW67HmM=";
+  vendorHash = "sha256-APzJQTeSNbWvF/RtfNL7XuXIY0Xa0VNbJdSggFicpSQ=";
 
   meta = {
     changelog = "https://github.com/deployphp/deployer/releases/tag/v${finalAttrs.version}";
