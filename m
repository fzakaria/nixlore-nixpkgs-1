From: "jrdsgl" <dayofdoom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update changedetection-io.nix
Date: Thu, 20 Feb 2025 02:28:58 +0000
Message-ID: <383539.patch.4074e00cefe3@nixpkgs.nixlore.dev>
In-Reply-To: <383539@nixpkgs.nixlore.dev>
References: <383539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383539/commits/4074e00cefe3d9498fdd7e7783a25a832ad0e1ce
X-GitHub-Login: dayofdoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

typo correction variables
---
 nixos/modules/services/web-apps/changedetection-io.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/changedetection-io.nix b/nixos/modules/services/web-apps/changedetection-io.nix
index 5fd340a0ead0..ff710d55d40c 100644
--- a/nixos/modules/services/web-apps/changedetection-io.nix
+++ b/nixos/modules/services/web-apps/changedetection-io.nix
@@ -73,7 +73,7 @@ in
       default = null;
       example = "/run/secrets/changedetection-io.env";
       description = ''
-        Securely pass environment variabels to changedetection-io.
+        Securely pass environment variables to changedetection-io.
 
         This can be used to set for example a frontend password reproducible via `SALTED_PASS`
         which convinetly also deactivates nags about the hosted version.
