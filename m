From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/66] nixos/gancio: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:21:22 +0000
Message-ID: <381524.patch.fdc9f3e38b70@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/fdc9f3e38b7043eefe5a6b7ce3b6bab73f8f0b89
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/gancio.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/gancio.nix b/nixos/modules/services/web-apps/gancio.nix
index 997384521e8a..a1ec26e2b247 100644
--- a/nixos/modules/services/web-apps/gancio.nix
+++ b/nixos/modules/services/web-apps/gancio.nix
@@ -148,7 +148,7 @@ in
       };
       description = ''
         Override default locales within gancio.
-        See [https://framagit.org/les/gancio/tree/master/locales](default languages and locales).
+        See [default languages and locales](https://framagit.org/les/gancio/tree/master/locales).
       '';
     };
 
