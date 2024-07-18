From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] turbo: add maintainer getchoo
Date: Thu, 18 Jul 2024 23:56:44 +0000
Message-ID: <328295.patch.9b39cbf64694@nixpkgs.nixlore.dev>
In-Reply-To: <328295@nixpkgs.nixlore.dev>
References: <328295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328295/commits/9b39cbf646946f94635b54a8ff64c2fc63a8e53d
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/turbo-unwrapped/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tu/turbo-unwrapped/package.nix b/pkgs/by-name/tu/turbo-unwrapped/package.nix
index 5c4d72893ff2..42908110f865 100644
--- a/pkgs/by-name/tu/turbo-unwrapped/package.nix
+++ b/pkgs/by-name/tu/turbo-unwrapped/package.nix
@@ -87,7 +87,10 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://turbo.build/";
     changelog = "https://github.com/vercel/turbo/releases/tag/v${version}";
     license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [ dlip ];
+    maintainers = with lib.maintainers; [
+      dlip
+      getchoo
+    ];
     mainProgram = "turbo";
   };
 }
