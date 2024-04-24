From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] nixos/tests/nextcloud: test NextCloud 29 (Hub 8) too
Date: Wed, 24 Apr 2024 17:36:30 +0000
Message-ID: <306595.patch.4a76833a0d7d@nixpkgs.nixlore.dev>
In-Reply-To: <306595@nixpkgs.nixlore.dev>
References: <306595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306595/commits/4a76833a0d7dff8c076e7b534ccf68c588f8a445
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 nixos/tests/nextcloud/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/nextcloud/default.nix b/nixos/tests/nextcloud/default.nix
index 84ac37153727..f625c107be22 100644
--- a/nixos/tests/nextcloud/default.nix
+++ b/nixos/tests/nextcloud/default.nix
@@ -22,4 +22,4 @@ foldl
     };
   })
 { }
-  [ 26 27 28 ]
+  [ 26 27 28 29 ]
