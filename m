From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/66] nixos/stirling-pdf: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:21:35 +0000
Message-ID: <381524.patch.0083abb77de6@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/0083abb77de664484482b50950a7f51e6233b011
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/stirling-pdf.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/stirling-pdf.nix b/nixos/modules/services/web-apps/stirling-pdf.nix
index 03946c6254dc..d6ecc8ccb9c3 100644
--- a/nixos/modules/services/web-apps/stirling-pdf.nix
+++ b/nixos/modules/services/web-apps/stirling-pdf.nix
@@ -28,7 +28,7 @@ in
       };
       description = ''
         Environment variables for the stirling-pdf app.
-        See https://github.com/Stirling-Tools/Stirling-PDF#customisation for available options.
+        See <https://github.com/Stirling-Tools/Stirling-PDF#customisation> for available options.
       '';
     };
 
