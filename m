From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/monado: add meta.wikiPages
Date: Mon, 28 Oct 2024 19:57:16 +0000
Message-ID: <351969.patch.38571833c949@nixpkgs.nixlore.dev>
In-Reply-To: <351969@nixpkgs.nixlore.dev>
References: <351969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351969/commits/38571833c949f60375b6ae8b43043429bea67dac
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 nixos/modules/services/hardware/monado.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/monado.nix b/nixos/modules/services/hardware/monado.nix
index 9f9c6c39a0b4..7e33e095384c 100644
--- a/nixos/modules/services/hardware/monado.nix
+++ b/nixos/modules/services/hardware/monado.nix
@@ -98,5 +98,10 @@ in
     };
   };
 
-  meta.maintainers = with lib.maintainers; [ Scrumplex ];
+  meta = {
+    maintainers = with lib.maintainers; [ Scrumplex ];
+    wikiPages = [
+      "https://wiki.nixos.org/wiki/VR"
+    ];
+  };
 }
