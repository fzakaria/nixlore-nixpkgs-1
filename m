From: "uku" <hi@uku.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] reposilite: add uku3lig to maintainers
Date: Sun, 12 Jan 2025 11:20:09 +0000
Message-ID: <373148.patch.0acbc1917df2@nixpkgs.nixlore.dev>
In-Reply-To: <373148@nixpkgs.nixlore.dev>
References: <373148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373148/commits/0acbc1917df26a28a2739fc697e2b6706ffe7321
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reposilite/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/reposilite/package.nix b/pkgs/by-name/re/reposilite/package.nix
index 426da3db55eb..a0f78b2fc201 100644
--- a/pkgs/by-name/re/reposilite/package.nix
+++ b/pkgs/by-name/re/reposilite/package.nix
@@ -35,7 +35,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/dzikoysk/reposilite";
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ jamalam ];
+    maintainers = with lib.maintainers; [
+      jamalam
+      uku3lig
+    ];
     inherit (jre_headless.meta) platforms;
     mainProgram = "reposilite";
   };
