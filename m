From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/engelsystem: fix typo in docs
Date: Fri, 17 Jan 2025 18:04:58 +0000
Message-ID: <374596.patch.3252fed91a53@nixpkgs.nixlore.dev>
In-Reply-To: <374596@nixpkgs.nixlore.dev>
References: <374596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374596/commits/3252fed91a53d07a444dd76d326cb15090c6ebed
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/engelsystem.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/engelsystem.nix b/nixos/modules/services/web-apps/engelsystem.nix
index 07e1d8c735e9..887bee6f292a 100644
--- a/nixos/modules/services/web-apps/engelsystem.nix
+++ b/nixos/modules/services/web-apps/engelsystem.nix
@@ -43,7 +43,7 @@ in
       default = true;
       description = ''
         Whether to create a local database automatically.
-        This will override every database setting in {option}`services.engelsystem.config`.
+        This will override every database setting in {option}`services.engelsystem.settings`.
       '';
     };
 
