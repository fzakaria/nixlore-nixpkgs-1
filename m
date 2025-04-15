From: "Thomas Singer" <tmssngr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] smartgit: add tmssngr to maintainers
Date: Tue, 15 Apr 2025 08:35:32 +0000
Message-ID: <398798.patch.3fa047870444@nixpkgs.nixlore.dev>
In-Reply-To: <398798@nixpkgs.nixlore.dev>
References: <398798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398798/commits/3fa0478704444c42f1016e8632386f5275056aad
X-GitHub-Login: tmssngr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smartgit/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sm/smartgit/package.nix b/pkgs/by-name/sm/smartgit/package.nix
index e791f07b37c7..15b19494541c 100644
--- a/pkgs/by-name/sm/smartgit/package.nix
+++ b/pkgs/by-name/sm/smartgit/package.nix
@@ -108,6 +108,9 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.unfree;
     mainProgram = "smartgit";
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ jraygauthier ];
+    maintainers = with lib.maintainers; [
+      jraygauthier
+      tmssngr
+    ];
   };
 })
