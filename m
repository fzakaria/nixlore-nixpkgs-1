From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] f2: add prince213 to maintainers
Date: Sat, 17 May 2025 18:37:05 +0000
Message-ID: <408089.patch.40e8b3db117b@nixpkgs.nixlore.dev>
In-Reply-To: <408089@nixpkgs.nixlore.dev>
References: <408089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408089/commits/40e8b3db117b31b90073ea2fd513bde3fa33a2c1
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/f2/f2/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/f2/f2/package.nix b/pkgs/by-name/f2/f2/package.nix
index 4877de55a658..de0c4a6d4254 100644
--- a/pkgs/by-name/f2/f2/package.nix
+++ b/pkgs/by-name/f2/f2/package.nix
@@ -30,7 +30,10 @@ buildGoModule (finalAttrs: {
     description = "Command-line batch renaming tool";
     homepage = "https://github.com/ayoisaiah/f2";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ zendo ];
+    maintainers = with lib.maintainers; [
+      prince213
+      zendo
+    ];
     mainProgram = "f2";
   };
 })
