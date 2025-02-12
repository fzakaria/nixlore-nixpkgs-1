From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/66] nixos/headscale: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:21:10 +0000
Message-ID: <381524.patch.7f327fc4bddd@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/7f327fc4bdddc3f5b3195a905994dc9ff621687f
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/headscale.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
index bca8493c867f..bd17f005f69b 100644
--- a/nixos/modules/services/networking/headscale.nix
+++ b/nixos/modules/services/networking/headscale.nix
@@ -228,7 +228,7 @@ in
                   default = true;
                   description = ''
                     Enable WAL mode for SQLite. This is recommended for production environments.
-                    https://www.sqlite.org/wal.html
+                    <https://www.sqlite.org/wal.html>
                   '';
                   example = true;
                 };
