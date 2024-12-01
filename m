From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] skim: add getchoo to maintainers
Date: Sun, 01 Dec 2024 05:08:52 +0000
Message-ID: <360665.patch.6f34fc5d4ecf@nixpkgs.nixlore.dev>
In-Reply-To: <360665@nixpkgs.nixlore.dev>
References: <360665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360665/commits/6f34fc5d4ecf8f57c2a2f573a34b71f188485513
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skim/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sk/skim/package.nix b/pkgs/by-name/sk/skim/package.nix
index 663bed914799..f2699098db37 100644
--- a/pkgs/by-name/sk/skim/package.nix
+++ b/pkgs/by-name/sk/skim/package.nix
@@ -64,7 +64,10 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/lotabout/skim";
     changelog = "https://github.com/skim-rs/skim/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dywedir ];
+    maintainers = with lib.maintainers; [
+      dywedir
+      getchoo
+    ];
     mainProgram = "sk";
   };
 }
