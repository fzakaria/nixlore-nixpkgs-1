From: "David Casier" <david.casier@aevoo.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] (IN PROGRESS) conf to yaml conversion
Date: Wed, 29 Jan 2025 19:59:04 +0000
Message-ID: <377801.patch.5aa72ca9e39f@nixpkgs.nixlore.dev>
In-Reply-To: <377801@nixpkgs.nixlore.dev>
References: <377801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377801/commits/5aa72ca9e39ff0721a36cb82f2240bf15fcb9d5d
X-GitHub-Login: dcasier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/pdns-recursor.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/pdns-recursor.nix b/nixos/modules/services/networking/pdns-recursor.nix
index 1898ce6eb5aa..ebf147c56e36 100644
--- a/nixos/modules/services/networking/pdns-recursor.nix
+++ b/nixos/modules/services/networking/pdns-recursor.nix
@@ -278,7 +278,7 @@ in
     };
 
     luaConfig = mkOption {
-      type = settingsFormat.type;
+      type = types.lines;
       default = "";
       description = ''
         The content Lua configuration file for PowerDNS Recursor. See
