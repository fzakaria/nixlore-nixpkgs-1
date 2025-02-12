From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 62/66] nixos/slskd: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:21:34 +0000
Message-ID: <381524.patch.f14e16022338@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/f14e16022338d7672c889678259cc094a313f498
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/slskd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/slskd.nix b/nixos/modules/services/web-apps/slskd.nix
index 7d4bc66c7399..208deee88b4d 100644
--- a/nixos/modules/services/web-apps/slskd.nix
+++ b/nixos/modules/services/web-apps/slskd.nix
@@ -52,7 +52,7 @@ in {
         Web interface credentials should also be set here in `SLSKD_USERNAME` and `SLSKD_PASSWORD`.
         Other, optional credentials like SOCKS5 with `SLSKD_SLSK_PROXY_USERNAME` and `SLSKD_SLSK_PROXY_PASSWORD`
         should all reside here instead of in the world-readable nix store.
-        Variables are documented at https://github.com/slskd/slskd/blob/master/docs/config.md
+        Variables are documented at <https://github.com/slskd/slskd/blob/master/docs/config.md>
       '';
     };
 
