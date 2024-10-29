From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/corectrl: add Scrumplex as maintainer
Date: Tue, 29 Oct 2024 17:46:38 +0000
Message-ID: <352151.patch.0269ce97e66c@nixpkgs.nixlore.dev>
In-Reply-To: <352151@nixpkgs.nixlore.dev>
References: <352151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352151/commits/0269ce97e66ca88f478e4b9289dccd62902edb19
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 nixos/modules/hardware/corectrl.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/corectrl.nix b/nixos/modules/hardware/corectrl.nix
index 88b94e12f6b6..821c3729243b 100644
--- a/nixos/modules/hardware/corectrl.nix
+++ b/nixos/modules/hardware/corectrl.nix
@@ -59,5 +59,5 @@ in
     })
   ]);
 
-  meta.maintainers = with lib.maintainers; [ artturin ];
+  meta.maintainers = with lib.maintainers; [ artturin Scrumplex ];
 }
