From: "Honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libhangul: add honnip as maintainer
Date: Sun, 11 May 2025 12:44:12 +0000
Message-ID: <406162.patch.9eb0df0cd856@nixpkgs.nixlore.dev>
In-Reply-To: <406162@nixpkgs.nixlore.dev>
References: <406162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406162/commits/9eb0df0cd8562c66c4d20bc40cc5643ee945311e
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libhangul/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libhangul/package.nix b/pkgs/by-name/li/libhangul/package.nix
index 926d1ecaa749..86b677c8aa2a 100644
--- a/pkgs/by-name/li/libhangul/package.nix
+++ b/pkgs/by-name/li/libhangul/package.nix
@@ -23,7 +23,10 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "hangul";
     homepage = "https://github.com/libhangul/libhangul";
     license = lib.licenses.lgpl21;
-    maintainers = [ lib.maintainers.ianwookim ];
+    maintainers = with lib.maintainers; [
+      ianwookim
+      honnip
+    ];
     platforms = lib.platforms.linux;
   };
 })
