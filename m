From: "cheeseecake" <chaneln95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] logseq: add maintainer cheesecake
Date: Sat, 31 Aug 2024 12:13:09 +0000
Message-ID: <338607.patch.b0381962830e@nixpkgs.nixlore.dev>
In-Reply-To: <338607@nixpkgs.nixlore.dev>
References: <338607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338607/commits/b0381962830e1cb1dffe12df1966edeedeb1fcc1
X-GitHub-Login: cheeseecake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/logseq/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lo/logseq/package.nix b/pkgs/by-name/lo/logseq/package.nix
index 72bedaf64f36..6c0e0dd0d7bc 100644
--- a/pkgs/by-name/lo/logseq/package.nix
+++ b/pkgs/by-name/lo/logseq/package.nix
@@ -92,7 +92,7 @@ in {
     changelog = "https://github.com/logseq/logseq/releases/tag/${version}";
     license = lib.licenses.agpl3Plus;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ cheeseecake ];
     platforms = [ "x86_64-linux" ] ++ lib.platforms.darwin;
     mainProgram = "logseq";
   };
