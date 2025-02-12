From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/66] nixos/epmd: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:21:08 +0000
Message-ID: <381524.patch.9eaa44a93dd3@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/9eaa44a93dd34f86ee8d2208dcc8d9a6652cfa9d
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/epmd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/epmd.nix b/nixos/modules/services/networking/epmd.nix
index d1794e8c2e26..c17a7c974fa7 100644
--- a/nixos/modules/services/networking/epmd.nix
+++ b/nixos/modules/services/networking/epmd.nix
@@ -25,7 +25,7 @@ in
       default = "[::]:4369";
       description = ''
         the listenStream used by the systemd socket.
-        see https://www.freedesktop.org/software/systemd/man/systemd.socket.html#ListenStream= for more information.
+        see <https://www.freedesktop.org/software/systemd/man/systemd.socket.html#ListenStream=> for more information.
         use this to change the port epmd will run on.
         if not defined, epmd will use "[::]:4369"
       '';
