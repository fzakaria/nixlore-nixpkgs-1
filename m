From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/66] nixos/invidious-router: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:20:44 +0000
Message-ID: <381524.patch.61a861f592bb@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/61a861f592bbe8dae6fa0c9c3b74b2264e6745e0
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/invidious-router.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/invidious-router.nix b/nixos/modules/services/misc/invidious-router.nix
index 0300d1190f6b..f28538981e27 100644
--- a/nixos/modules/services/misc/invidious-router.nix
+++ b/nixos/modules/services/misc/invidious-router.nix
@@ -66,7 +66,7 @@ in
       };
       description = ''
         Configuration for invidious-router.
-        Check https://gitlab.com/gaincoder/invidious-router#configuration
+        Check <https://gitlab.com/gaincoder/invidious-router#configuration>
         for configuration options.
       '';
     };
