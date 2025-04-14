From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] nixos/kodi: add firewalld files
Date: Mon, 14 Apr 2025 15:03:25 +0000
Message-ID: <398587.patch.bd3e75bf784b@nixpkgs.nixlore.dev>
In-Reply-To: <398587@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587/commits/bd3e75bf784bf4e36c527aad102864c228858bf6
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/kodi.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/x11/desktop-managers/kodi.nix b/nixos/modules/services/x11/desktop-managers/kodi.nix
index 0dd2f8ffb829..01252e47b37e 100644
--- a/nixos/modules/services/x11/desktop-managers/kodi.nix
+++ b/nixos/modules/services/x11/desktop-managers/kodi.nix
@@ -38,5 +38,7 @@ in
     ];
 
     environment.systemPackages = [ cfg.package ];
+
+    services.firewalld.packages = [ cfg.package ];
   };
 }
