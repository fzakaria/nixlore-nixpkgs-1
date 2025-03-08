From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] iwe: add HeitorAugustoLN as a maintainer
Date: Sat, 08 Mar 2025 01:19:19 +0000
Message-ID: <388105.patch.71ebf25ac8dc@nixpkgs.nixlore.dev>
In-Reply-To: <388105@nixpkgs.nixlore.dev>
References: <388105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388105/commits/71ebf25ac8dcac8ff0a2a0767a7a326a10101a63
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/iw/iwe/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/iw/iwe/package.nix b/pkgs/by-name/iw/iwe/package.nix
index 3cec07ceb003..4a9c2039a3f2 100644
--- a/pkgs/by-name/iw/iwe/package.nix
+++ b/pkgs/by-name/iw/iwe/package.nix
@@ -39,7 +39,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Personal knowledge management system (editor plugin & command line utility)";
     homepage = "https://iwe.md/";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ phrmendes ];
+    maintainers = with lib.maintainers; [
+      phrmendes
+      HeitorAugustoLN
+    ];
     mainProgram = "iwe";
   };
 })
