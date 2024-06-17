From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] eask: add piotrkwiecinski to maintainers
Date: Mon, 17 Jun 2024 22:03:53 +0000
Message-ID: <320621.patch.59f5a90d5222@nixpkgs.nixlore.dev>
In-Reply-To: <320621@nixpkgs.nixlore.dev>
References: <320621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320621/commits/59f5a90d522279a272bf701dcddb9048a5bc5e7c
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/eask/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ea/eask/package.nix b/pkgs/by-name/ea/eask/package.nix
index 43bce20ba73c..3f7fb419795b 100644
--- a/pkgs/by-name/ea/eask/package.nix
+++ b/pkgs/by-name/ea/eask/package.nix
@@ -25,6 +25,9 @@ buildNpmPackage rec {
     homepage = "https://emacs-eask.github.io/";
     license = lib.licenses.gpl3Plus;
     mainProgram = "eask";
-    maintainers = with lib.maintainers; [ jcs090218 ];
+    maintainers = with lib.maintainers; [
+      jcs090218
+      piotrkwiecinski
+    ];
   };
 }
