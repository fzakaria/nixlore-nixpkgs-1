From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/66] nixos/nitter: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:20:46 +0000
Message-ID: <381524.patch.a28cfb0dd1ad@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/a28cfb0dd1adc74a866979a6859fa4c497f1b3b0
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/nitter.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/nitter.nix b/nixos/modules/services/misc/nitter.nix
index 65aea391bcb5..39aa069936f1 100644
--- a/nixos/modules/services/misc/nitter.nix
+++ b/nixos/modules/services/misc/nitter.nix
@@ -318,7 +318,7 @@ in
           Add settings here to override NixOS module generated settings.
 
           Check the official repository for the available settings:
-          https://github.com/zedeus/nitter/blob/master/nitter.example.conf
+          <https://github.com/zedeus/nitter/blob/master/nitter.example.conf>
         '';
       };
 
@@ -334,7 +334,7 @@ in
 
           {"oauth_token":"some_token","oauth_token_secret":"some_secret_key"}
 
-          See https://github.com/zedeus/nitter/wiki/Guest-Account-Branch-Deployment
+          See <https://github.com/zedeus/nitter/wiki/Guest-Account-Branch-Deployment>
           for more information on guest accounts and how to generate them.
         '';
       };
