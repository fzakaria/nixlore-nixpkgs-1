From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_4/4]_add_description_=F0=9F=98=B3?=
Date: Mon, 16 Oct 2023 23:51:12 +0000
Message-ID: <261524.patch.5cd6a92abfb8@nixpkgs.nixlore.dev>
In-Reply-To: <261524@nixpkgs.nixlore.dev>
References: <261524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261524/commits/5cd6a92abfb84259b7f5bc08bdfe1720b71554c9
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/gnunet.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/gnunet.nix b/nixos/modules/services/networking/gnunet.nix
index a66afb1aa5f0..49d473a1b8e2 100644
--- a/nixos/modules/services/networking/gnunet.nix
+++ b/nixos/modules/services/networking/gnunet.nix
@@ -21,6 +21,7 @@ in
             };
           };
         };
+        description = "Freeform settings for the system gnunet daemon";
       };
     };
   };
