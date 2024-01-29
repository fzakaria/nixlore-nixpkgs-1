From: "octodi" <octodi@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] Revert "Update nixos/modules/programs/nist-feed.nix"
Date: Mon, 29 Jan 2024 17:54:34 +0000
Message-ID: <284812.patch.cbd62b535de5@nixpkgs.nixlore.dev>
In-Reply-To: <284812@nixpkgs.nixlore.dev>
References: <284812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284812/commits/cbd62b535de534c73062d36cbbd9680a28b478a5
X-GitHub-Login: octodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 01ef3c2fa21bbb6f553a36205d2dfd27c5a41d9b.
---
 nixos/modules/programs/nist-feed.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/programs/nist-feed.nix b/nixos/modules/programs/nist-feed.nix
index b482a2550f57..f1a3e68c3418 100644
--- a/nixos/modules/programs/nist-feed.nix
+++ b/nixos/modules/programs/nist-feed.nix
@@ -24,8 +24,6 @@ in
         default = "*:0/30";
         description = mdDoc ''
           How often NIST-Feed executes.
-          
-          This should be configured in the format specified in {manpage}`systemd.time(7)`
         '';
       };
     };
