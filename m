From: "utopiatopia" <98685984+utopiatopia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cemu-ti: add aarch64-linux platform
Date: Mon, 18 Nov 2024 05:35:50 +0000
Message-ID: <356874.patch.6960c3bacccb@nixpkgs.nixlore.dev>
In-Reply-To: <356874@nixpkgs.nixlore.dev>
References: <356874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356874/commits/6960c3bacccbf1a1cd223c4e42bafcffda7417ce
X-GitHub-Login: utopiatopia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/cemu-ti/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/math/cemu-ti/default.nix b/pkgs/applications/science/math/cemu-ti/default.nix
index ede8bba1bb40..e9ad6e12f6f1 100644
--- a/pkgs/applications/science/math/cemu-ti/default.nix
+++ b/pkgs/applications/science/math/cemu-ti/default.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://ce-programming.github.io/CEmu";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ clevor ];
-    platforms = [ "x86_64-linux" "x86_64-darwin" ];
+    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" ];
     broken = stdenv.hostPlatform.isDarwin;
   };
 })
