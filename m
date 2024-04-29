From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/mautrix-meta: change management_room_text.welcome for facebook
Date: Mon, 29 Apr 2024 17:40:44 +0000
Message-ID: <307803.patch.53bfd8033cb0@nixpkgs.nixlore.dev>
In-Reply-To: <307803@nixpkgs.nixlore.dev>
References: <307803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307803/commits/53bfd8033cb08ae9f802122611999eebf241dedf
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/mautrix-meta.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/matrix/mautrix-meta.nix b/nixos/modules/services/matrix/mautrix-meta.nix
index f0905c3af129..a622fe8bce8b 100644
--- a/nixos/modules/services/matrix/mautrix-meta.nix
+++ b/nixos/modules/services/matrix/mautrix-meta.nix
@@ -541,6 +541,7 @@ in {
 
             bridge = {
               username_template = mkDefault "facebook_{{.}}";
+              management_room_text.welcome = "Hello, I'm an Facebook bridge bot.";
             };
 
             appservice = {
