From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/ente-auth: add maintainer gepbird
Date: Thu, 03 Jul 2025 00:30:15 +0000
Message-ID: <421940.patch.6891728e3437@nixpkgs.nixlore.dev>
In-Reply-To: <421940@nixpkgs.nixlore.dev>
References: <421940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421940/commits/6891728e3437859b1a06536b60868f0106acb535
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/ente-auth.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/ente-auth.nix b/nixos/modules/programs/ente-auth.nix
index 1b676868b7d4..18a82fe686a1 100644
--- a/nixos/modules/programs/ente-auth.nix
+++ b/nixos/modules/programs/ente-auth.nix
@@ -20,5 +20,8 @@ in
     ) true;
   };
 
-  meta.maintainers = with lib.maintainers; [ yiyu ];
+  meta.maintainers = with lib.maintainers; [
+    gepbird
+    yiyu
+  ];
 }
