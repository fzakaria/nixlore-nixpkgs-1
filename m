From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/sway: add meta.wikiPages
Date: Mon, 28 Oct 2024 19:57:17 +0000
Message-ID: <351969.patch.417b9fa3a90f@nixpkgs.nixlore.dev>
In-Reply-To: <351969@nixpkgs.nixlore.dev>
References: <351969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351969/commits/417b9fa3a90f96ebc55c0f44309dff2ceecb1b50
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 nixos/modules/programs/wayland/sway.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/wayland/sway.nix b/nixos/modules/programs/wayland/sway.nix
index 1fae6b120074..58d192c7bd39 100644
--- a/nixos/modules/programs/wayland/sway.nix
+++ b/nixos/modules/programs/wayland/sway.nix
@@ -165,5 +165,8 @@ in
     })
   ]);
 
-  meta.maintainers = with lib.maintainers; [ primeos colemickens ];
+  meta = {
+    maintainers = with lib.maintainers; [ primeos colemickens ];
+    wikiPages = ["https://wiki.nixos.org/wiki/Sway"];
+  };
 }
