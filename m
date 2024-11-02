From: "Yongun Seong" <nevivurn@nevi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/kavita: fmt
Date: Sat, 02 Nov 2024 13:31:39 +0000
Message-ID: <353120.patch.e251102f3d66@nixpkgs.nixlore.dev>
In-Reply-To: <353120@nixpkgs.nixlore.dev>
References: <353120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353120/commits/e251102f3d66a9b08d4779fd035d236f28a58a2e
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/kavita.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/kavita.nix b/nixos/modules/services/web-apps/kavita.nix
index a4d95a3bd0e1..c6ded09e1787 100644
--- a/nixos/modules/services/web-apps/kavita.nix
+++ b/nixos/modules/services/web-apps/kavita.nix
@@ -119,5 +119,8 @@ in
     };
   };
 
-  meta.maintainers = with lib.maintainers; [ misterio77 nevivurn ];
+  meta.maintainers = with lib.maintainers; [
+    misterio77
+    nevivurn
+  ];
 }
