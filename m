From: "TheRealGramdalf" <gramdalftech@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caddy: fix group option description
Date: Wed, 17 Jul 2024 22:03:39 +0000
Message-ID: <328034.patch.2f1cfa742d53@nixpkgs.nixlore.dev>
In-Reply-To: <328034@nixpkgs.nixlore.dev>
References: <328034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328034/commits/2f1cfa742d53bbdaf315c4426f0e4de42a52ccb2
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/caddy/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
index 064a0c71b586..37b1c460f765 100644
--- a/nixos/modules/services/web-servers/caddy/default.nix
+++ b/nixos/modules/services/web-servers/caddy/default.nix
@@ -84,12 +84,12 @@ in
       default = "caddy";
       type = types.str;
       description = ''
-        Group account under which caddy runs.
+        Group under which caddy runs.
 
         ::: {.note}
-        If left as the default value this user will automatically be created
+        If left as the default value this group will automatically be created
         on system activation, otherwise you are responsible for
-        ensuring the user exists before the Caddy service starts.
+        ensuring the group exists before the Caddy service starts.
         :::
       '';
     };
