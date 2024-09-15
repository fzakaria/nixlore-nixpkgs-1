From: "M. Ian Graham" <games@miangraham.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dendrite: fix broken example conf link
Date: Sun, 15 Sep 2024 12:35:53 +0000
Message-ID: <342056.patch.70f53bf307af@nixpkgs.nixlore.dev>
In-Reply-To: <342056@nixpkgs.nixlore.dev>
References: <342056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342056/commits/70f53bf307afef70447b233c424e43bb3ad9ed20
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example config yaml has moved to: https://github.com/matrix-org/dendrite/blob/main/dendrite-sample.yaml
---
 nixos/modules/services/matrix/dendrite.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/matrix/dendrite.nix b/nixos/modules/services/matrix/dendrite.nix
index 5152dfadf2e5..fdd91d776254 100644
--- a/nixos/modules/services/matrix/dendrite.nix
+++ b/nixos/modules/services/matrix/dendrite.nix
@@ -258,7 +258,7 @@ in
       default = { };
       description = ''
         Configuration for dendrite, see:
-        <https://github.com/matrix-org/dendrite/blob/master/dendrite-config.yaml>
+        <https://github.com/matrix-org/dendrite/blob/main/dendrite-sample.yaml>
         for available options with which to populate settings.
       '';
     };
