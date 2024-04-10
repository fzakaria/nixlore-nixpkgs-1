From: "Will Leinweber" <will@bitfission.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] collision: mark as broken
Date: Wed, 10 Apr 2024 18:31:14 +0000
Message-ID: <303173.patch.0491852c1a34@nixpkgs.nixlore.dev>
In-Reply-To: <303173@nixpkgs.nixlore.dev>
References: <303173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303173/commits/0491852c1a344b6117abffe3fabda45764b801fd
X-GitHub-Login: will
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/collision/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/collision/default.nix b/pkgs/applications/misc/collision/default.nix
index 1f05eb614f0d..f1c3e3b272e4 100644
--- a/pkgs/applications/misc/collision/default.nix
+++ b/pkgs/applications/misc/collision/default.nix
@@ -87,5 +87,6 @@ crystal.buildCrystalPackage rec {
     license = licenses.bsd2;
     mainProgram = "collision";
     maintainers = with maintainers; [ sund3RRR ];
+    broken = true; # gi-crystal error: fatal - Binding config already loaded for Gio namespace.
   };
 }
