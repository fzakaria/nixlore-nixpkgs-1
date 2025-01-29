From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/homebox: fix link to documentation
Date: Wed, 29 Jan 2025 18:12:39 +0000
Message-ID: <377788.patch.aaa268822097@nixpkgs.nixlore.dev>
In-Reply-To: <377788@nixpkgs.nixlore.dev>
References: <377788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377788/commits/aaa268822097465e98bb093707e630c7999617f7
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/homebox.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/homebox.nix b/nixos/modules/services/web-apps/homebox.nix
index e3a4c0faa8e9..a6f4a58d0e57 100644
--- a/nixos/modules/services/web-apps/homebox.nix
+++ b/nixos/modules/services/web-apps/homebox.nix
@@ -29,7 +29,7 @@ in
       '';
       description = ''
         The homebox configuration as Environment variables. For definitions and available options see the upstream
-        [documentation](https://homebox.software/en/quick-start.html#env-variables-configuration).
+        [documentation](https://homebox.software/en/configure-homebox.html).
       '';
     };
   };
