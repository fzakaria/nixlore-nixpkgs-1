From: "Vladimir Timofeenko" <id@vtimofeenko.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/homebox: fix link to documentation
Date: Wed, 02 Jul 2025 15:29:58 +0000
Message-ID: <421819.patch.7e7b797156d0@nixpkgs.nixlore.dev>
In-Reply-To: <421819@nixpkgs.nixlore.dev>
References: <421819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421819/commits/7e7b797156d0abb119d244784828da934da42125
X-GitHub-Login: VTimofeenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/homebox.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/homebox.nix b/nixos/modules/services/web-apps/homebox.nix
index 8a45616b8c1f..7c683763ee00 100644
--- a/nixos/modules/services/web-apps/homebox.nix
+++ b/nixos/modules/services/web-apps/homebox.nix
@@ -32,7 +32,7 @@ in
       '';
       description = ''
         The homebox configuration as Environment variables. For definitions and available options see the upstream
-        [documentation](https://homebox.software/en/configure-homebox.html).
+        [documentation](https://homebox.software/en/configure/#configure-homebox).
       '';
     };
     database = {
