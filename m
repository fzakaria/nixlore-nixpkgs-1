From: "kennycallado" <kennycallado@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/icewm: Update icewm start command Preferred way to start session in icewm. [docs](https://ice-wm.org/man/icewm-session)
Date: Mon, 15 Jan 2024 15:58:31 +0000
Message-ID: <281162.patch.73cb33678527@nixpkgs.nixlore.dev>
In-Reply-To: <281162@nixpkgs.nixlore.dev>
References: <281162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281162/commits/73cb33678527ddc323c7fcef3d17ac85603e5b02
X-GitHub-Login: kennycallado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/window-managers/icewm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/window-managers/icewm.nix b/nixos/modules/services/x11/window-managers/icewm.nix
index 48741aa41d85..e3cb5cc3be2b 100644
--- a/nixos/modules/services/x11/window-managers/icewm.nix
+++ b/nixos/modules/services/x11/window-managers/icewm.nix
@@ -17,7 +17,7 @@ in
       { name = "icewm";
         start =
           ''
-            ${pkgs.icewm}/bin/icewm &
+            ${pkgs.icewm}/bin/icewm-session &
             waitPID=$!
           '';
       };
