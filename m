From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nodePackages.coinmon: remove
Date: Tue, 20 Feb 2024 08:08:45 +0000
Message-ID: <290138.patch.f64676ee0e5e@nixpkgs.nixlore.dev>
In-Reply-To: <290138@nixpkgs.nixlore.dev>
References: <290138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290138/commits/f64676ee0e5e6e9d29888a72bbe7242526da91ac
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

coinmon was removed since it was abandoned upstream
---
 pkgs/development/node-packages/aliases.nix        | 1 +
 pkgs/development/node-packages/node-packages.json | 1 -
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
index 34751db8f193..64708d8ffd92 100644
--- a/pkgs/development/node-packages/aliases.nix
+++ b/pkgs/development/node-packages/aliases.nix
@@ -66,6 +66,7 @@ mapAliases {
   inherit (pkgs) clean-css-cli; # added 2023-08-18
   inherit (pkgs) clubhouse-cli; # added 2023-08-18
   coc-imselect = throw "coc-imselect was removed because it was broken"; # added 2023-08-21
+  coinmon = throw "coinmon was removed since it was abandoned upstream"; # added 2024-03-19
   coffee-script = pkgs.coffeescript; # added 2023-08-18
   inherit (pkgs) configurable-http-proxy; # added 2023-08-19
   inherit (pkgs) cordova; # added 2023-08-18
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index de10dd251f41..f7015177d57b 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -83,7 +83,6 @@
 , "coc-yaml"
 , "coc-yank"
 , "code-theme-converter"
-, "coinmon"
 , "concurrently"
 , "conventional-changelog-cli"
 , "cpy-cli"
