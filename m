From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] netbox_3_6: mark as EOL
Date: Mon, 22 Jan 2024 15:37:49 +0000
Message-ID: <282929.patch.02f6897b88ff@nixpkgs.nixlore.dev>
In-Reply-To: <282929@nixpkgs.nixlore.dev>
References: <282929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282929/commits/02f6897b88ffe1bdf251234b4cd6eff4ea213eea
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/netbox/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/web-apps/netbox/default.nix b/pkgs/servers/web-apps/netbox/default.nix
index 15e0a67de654..ea2981597496 100644
--- a/pkgs/servers/web-apps/netbox/default.nix
+++ b/pkgs/servers/web-apps/netbox/default.nix
@@ -18,6 +18,7 @@ lib.fix (self: {
     };
 
     maintainers = with lib.maintainers; [ minijackson n0emis raitobezarius ];
+    eol = true;
   };
 
   netbox_3_7 = callPackage generic {
