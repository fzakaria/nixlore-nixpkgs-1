From: "Sarah Brofeldt" <sarah@qtr.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gitlab: fix ardeterministic secret
Date: Tue, 03 Jun 2025 13:00:14 +0000
Message-ID: <413587.patch.e9f2b975df85@nixpkgs.nixlore.dev>
In-Reply-To: <413587@nixpkgs.nixlore.dev>
References: <413587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413587/commits/e9f2b975df85089839ae1c7520593b686fbf37bc
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Spelling error cropped up in the 24.11 backport only
---
 nixos/modules/services/misc/gitlab.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index 0358460e446b..9dcc4f5b0ab5 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -1540,7 +1540,7 @@ in
             ''}
             ${lib.optionalString (cfg.secrets.activeRecordDeterministicKeyFile != null) ''
               ardeterministic="$(<'${cfg.secrets.activeRecordDeterministicKeyFile}')"
-              export ardeterminstic
+              export ardeterministic
             ''}
             ${lib.optionalString (cfg.secrets.activeRecordSaltFile != null) ''
               arsalt="$(<'${cfg.secrets.activeRecordSaltFile}')"
