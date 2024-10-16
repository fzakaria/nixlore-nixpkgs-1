From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] pnpm: add maintainer gepbird
Date: Wed, 16 Oct 2024 17:17:58 +0000
Message-ID: <349093.patch.1cd839c46b83@nixpkgs.nixlore.dev>
In-Reply-To: <349093@nixpkgs.nixlore.dev>
References: <349093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349093/commits/1cd839c46b83f0e41dc3284496b2d589a580e3c4
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pnpm/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/pnpm/generic.nix b/pkgs/development/tools/pnpm/generic.nix
index 7050df448970..e3a0055ec318 100644
--- a/pkgs/development/tools/pnpm/generic.nix
+++ b/pkgs/development/tools/pnpm/generic.nix
@@ -73,7 +73,7 @@
     homepage = "https://pnpm.io/";
     changelog = "https://github.com/pnpm/pnpm/releases/tag/v${finalAttrs.version}";
     license = licenses.mit;
-    maintainers = with maintainers; [ Scrumplex ];
+    maintainers = with maintainers; [ Scrumplex gepbird ];
     platforms = platforms.all;
     mainProgram = "pnpm";
   };
