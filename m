From: "Maxwell Rupp" <gig@gignsky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/28] nixos/nufetch: added lib to maintainers
Date: Wed, 28 May 2025 15:48:58 +0000
Message-ID: <411780.patch.89b281a47ab4@nixpkgs.nixlore.dev>
In-Reply-To: <411780@nixpkgs.nixlore.dev>
References: <411780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411780/commits/89b281a47ab4a2a029baa0f37bb4af202f595275
X-GitHub-Login: gignsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/nufetch/nufetch.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/nufetch/nufetch.nix b/nixos/modules/programs/nufetch/nufetch.nix
index c32fa26e6358..099a1fea266d 100644
--- a/nixos/modules/programs/nufetch/nufetch.nix
+++ b/nixos/modules/programs/nufetch/nufetch.nix
@@ -122,5 +122,5 @@ in
     };
   };
 
-  meta.maintainers = with maintainers; [ gignsky ];
+  meta.maintainers = with lib.maintainers; [ gignsky ];
 }
