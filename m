From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/39] pshs: support all Unix platforms
Date: Thu, 11 Jul 2024 23:20:59 +0000
Message-ID: <326402.patch.4d9b59932d35@nixpkgs.nixlore.dev>
In-Reply-To: <326402@nixpkgs.nixlore.dev>
References: <326402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326402/commits/4d9b59932d35a35cbe83ae9a576734e6ff19b031
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/pshs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ps/pshs/package.nix b/pkgs/by-name/ps/pshs/package.nix
index 72423cc00ca4..72414aca0a7d 100644
--- a/pkgs/by-name/ps/pshs/package.nix
+++ b/pkgs/by-name/ps/pshs/package.nix
@@ -49,6 +49,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/mgorny/pshs";
     sourceProvenance = [ lib.sourceTypes.fromSource ];
     license = lib.licenses.bsd3;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
   };
 })
