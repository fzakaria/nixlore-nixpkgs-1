From: "Nishimara" <admin@abdulakh.fun>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] add description for disableIpv6
Date: Wed, 17 Jul 2024 12:34:00 +0000
Message-ID: <327903.patch.f2f44fc6fc35@nixpkgs.nixlore.dev>
In-Reply-To: <327903@nixpkgs.nixlore.dev>
References: <327903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327903/commits/f2f44fc6fc350022e52e1481b46397ae5e452f9b
X-GitHub-Login: Nishimara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/zapret.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/networking/zapret.nix b/nixos/modules/services/networking/zapret.nix
index e69a6708a70b..826d41418bf0 100644
--- a/nixos/modules/services/networking/zapret.nix
+++ b/nixos/modules/services/networking/zapret.nix
@@ -38,6 +38,9 @@ in {
       type = types.bool;
       # recommended by upstream
       default = true;
+      description = ''
+        Disable or enable usage of IpV6 by zapret
+      '';
     };
   };
 
