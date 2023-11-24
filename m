From: "Guanran928" <68757440+Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix.conf: fix extra space
Date: Fri, 24 Nov 2023 06:46:42 +0000
Message-ID: <269575.patch.e21b5b520a9f@nixpkgs.nixlore.dev>
In-Reply-To: <269575@nixpkgs.nixlore.dev>
References: <269575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269575/commits/e21b5b520a9f33f38cc451dab6d20dad2b3e4e8c
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/nix.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/nix.nix b/nixos/modules/config/nix.nix
index cee4f54db0cb..e22d7ef078c9 100644
--- a/nixos/modules/config/nix.nix
+++ b/nixos/modules/config/nix.nix
@@ -101,7 +101,7 @@ let
       text = ''
         # WARNING: this file is generated from the nix.* options in
         # your NixOS configuration, typically
-        # /etc/nixos/configuration.nix.  Do not edit it!
+        # /etc/nixos/configuration.nix. Do not edit it!
         ${mkKeyValuePairs cfg.settings}
         ${cfg.extraOptions}
       '';
