From: "Andreas Fuchs" <asf@boinkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Address review feedback: It's "configuration switch"
Date: Thu, 28 Nov 2024 02:46:07 +0000
Message-ID: <359724.patch.bc1cfec92030@nixpkgs.nixlore.dev>
In-Reply-To: <359724@nixpkgs.nixlore.dev>
References: <359724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359724/commits/bc1cfec92030da8d95deb0e46fcf095b7a3e3918
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/systemd-unit-options.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/systemd-unit-options.nix b/nixos/lib/systemd-unit-options.nix
index 44fef28ec11e..b158ab7fca96 100644
--- a/nixos/lib/systemd-unit-options.nix
+++ b/nixos/lib/systemd-unit-options.nix
@@ -540,7 +540,7 @@ in rec {
         default = false;
         description = ''
           If set, a changed unit is never assumed to be
-          socket-activated on configuration activation, even if
+          socket-activated on configuration switch, even if
           it might have associated socket units. Instead, the unit
           will be restarted (or stopped/started) as if it had no
           associated sockets.
