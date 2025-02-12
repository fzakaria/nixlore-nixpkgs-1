From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/66] nixos/dysnomia: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:20:40 +0000
Message-ID: <381524.patch.2b8ac4f8ef2f@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/2b8ac4f8ef2f7c8fcf8816d1b3aaa00d905049f7
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/dysnomia.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/dysnomia.nix b/nixos/modules/services/misc/dysnomia.nix
index 8d96f4264ede..d9e774822593 100644
--- a/nixos/modules/services/misc/dysnomia.nix
+++ b/nixos/modules/services/misc/dysnomia.nix
@@ -195,7 +195,7 @@ in
           modules for compatibility reasons! If you rely on these modules, consider
           migrating to better alternatives.
 
-          More information: https://raw.githubusercontent.com/svanderburg/dysnomia/f65a9a84827bcc4024d6b16527098b33b02e4054/README-legacy.md
+          More information: <https://raw.githubusercontent.com/svanderburg/dysnomia/f65a9a84827bcc4024d6b16527098b33b02e4054/README-legacy.md>
 
           If you have migrated already or don't rely on these Dysnomia modules, you can
           disable legacy mode with the following NixOS configuration option:
