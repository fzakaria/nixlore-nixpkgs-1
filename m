From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/66] nixos/kimai: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:21:25 +0000
Message-ID: <381524.patch.911f54e27859@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/911f54e278593ed820a0a56e490599421564e0be
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/kimai.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/kimai.nix b/nixos/modules/services/web-apps/kimai.nix
index 91735b282fcc..7db1cdaa538d 100644
--- a/nixos/modules/services/web-apps/kimai.nix
+++ b/nixos/modules/services/web-apps/kimai.nix
@@ -112,7 +112,7 @@ let
             description = ''
               MySQL *exact* version string. Not used if `createdLocally` is set,
               but must be set otherwise. See
-              https://www.kimai.org/documentation/installation.html#column-table_name-in-where-clause-is-ambiguous
+              <https://www.kimai.org/documentation/installation.html#column-table_name-in-where-clause-is-ambiguous>
               for how to set this value, especially if you're using MariaDB.
             '';
           };
