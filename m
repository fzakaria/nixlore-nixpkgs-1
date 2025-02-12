From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/66] nixos/mattermost: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:21:27 +0000
Message-ID: <381524.patch.e5e4644ddb42@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/e5e4644ddb42685c7f07631ce354973757c752fb
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/mattermost.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/mattermost.nix b/nixos/modules/services/web-apps/mattermost.nix
index 56799a744806..b1352778fee0 100644
--- a/nixos/modules/services/web-apps/mattermost.nix
+++ b/nixos/modules/services/web-apps/mattermost.nix
@@ -706,7 +706,7 @@ in
           ];
           description = ''
             Set commandline parameters to pass to matterircd. See
-            https://github.com/42wim/matterircd#usage for more information.
+            <https://github.com/42wim/matterircd#usage> for more information.
           '';
         };
       };
