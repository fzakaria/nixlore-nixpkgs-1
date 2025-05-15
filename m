From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] qdiskinfo: add ryand56 as maintainer
Date: Thu, 15 May 2025 11:19:37 +0000
Message-ID: <407327.patch.8a12281ffccf@nixpkgs.nixlore.dev>
In-Reply-To: <407327@nixpkgs.nixlore.dev>
References: <407327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407327/commits/8a12281ffccf3fc6a06717d74412a0d0ebed8fe4
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qd/qdiskinfo/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/qd/qdiskinfo/package.nix b/pkgs/by-name/qd/qdiskinfo/package.nix
index d54085b04b51..51a853f696d8 100644
--- a/pkgs/by-name/qd/qdiskinfo/package.nix
+++ b/pkgs/by-name/qd/qdiskinfo/package.nix
@@ -109,7 +109,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "CrystalDiskInfo alternative for Linux";
     homepage = "https://github.com/edisionnano/QDiskInfo";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ roydubnium ];
+    maintainers = with lib.maintainers; [
+      roydubnium
+      ryand56
+    ];
     platforms = lib.platforms.linux;
     mainProgram = "QDiskInfo";
   };
