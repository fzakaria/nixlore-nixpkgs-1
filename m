From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/66] nixos/gotify-server: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:21:23 +0000
Message-ID: <381524.patch.249f7ddc5771@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/249f7ddc57719393f83e8676879aa75a0d017ef3
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/gotify-server.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/gotify-server.nix b/nixos/modules/services/web-apps/gotify-server.nix
index 5f5a9f9f86bb..785d8751b30d 100644
--- a/nixos/modules/services/web-apps/gotify-server.nix
+++ b/nixos/modules/services/web-apps/gotify-server.nix
@@ -44,7 +44,7 @@ in
       };
       description = ''
         Config environment variables for the gotify-server.
-        See https://gotify.net/docs/config for more details.
+        See <https://gotify.net/docs/config> for more details.
       '';
     };
 
