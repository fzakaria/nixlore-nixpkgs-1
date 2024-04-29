From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] openasar: change license to agpl3Only
Date: Mon, 29 Apr 2024 20:39:56 +0000
Message-ID: <307836.patch.8f03eec5015b@nixpkgs.nixlore.dev>
In-Reply-To: <307836@nixpkgs.nixlore.dev>
References: <307836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307836/commits/8f03eec5015bad2885a5c95932dd2dfae781fb79
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openasar/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openasar/package.nix b/pkgs/by-name/op/openasar/package.nix
index 219b7809dcb9..4a17deed4e3d 100644
--- a/pkgs/by-name/op/openasar/package.nix
+++ b/pkgs/by-name/op/openasar/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Open-source alternative of Discord desktop's \"app.asar\".";
     homepage = "https://openasar.dev";
-    license = licenses.mit;
+    license = licenses.agpl3Only;
     maintainers = with maintainers; [ Scrumplex jopejoe1 ];
     platforms = nodejs.meta.platforms;
   };
