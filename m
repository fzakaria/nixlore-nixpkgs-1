From: "Noah Gitsham" <nhgitsham@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fail2ban: fix typo
Date: Tue, 12 Nov 2024 02:51:40 +0000
Message-ID: <355328.patch.bc5033805af0@nixpkgs.nixlore.dev>
In-Reply-To: <355328@nixpkgs.nixlore.dev>
References: <355328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355328/commits/bc5033805af00effef677af1d978b9a9c5c3ecf6
X-GitHub-Login: noahgitsham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bellow -> below
---
 nixos/modules/services/security/fail2ban.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
index b6ce42d7318c..8be2faa5754d 100644
--- a/nixos/modules/services/security/fail2ban.nix
+++ b/nixos/modules/services/security/fail2ban.nix
@@ -177,7 +177,7 @@ in
         type = types.nullOr types.str;
         example = "ban.Time * math.exp(float(ban.Count+1)*banFactor)/math.exp(1*banFactor)";
         description = ''
-          "bantime.formula" used by default to calculate next value of ban time, default value bellow,
+          "bantime.formula" used by default to calculate next value of ban time, default value below,
           the same ban time growing will be reached by multipliers 1, 2, 4, 8, 16, 32 ...
         '';
       };
