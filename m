From: "Cameron Smith" <cameron.ray.smith@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add cameronraysmith
Date: Fri, 04 Jul 2025 03:09:18 +0000
Message-ID: <422265.patch.a0fc435ac3b0@nixpkgs.nixlore.dev>
In-Reply-To: <422265@nixpkgs.nixlore.dev>
References: <422265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422265/commits/a0fc435ac3b08af0f9c1b97a99cc652430080205
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Cameron Smith <cameron.ray.smith@gmail.com>
---
 pkgs/by-name/st/star/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/star/package.nix b/pkgs/by-name/st/star/package.nix
index 9d3cb06e5a2c..de1df1bc4ef6 100644
--- a/pkgs/by-name/st/star/package.nix
+++ b/pkgs/by-name/st/star/package.nix
@@ -66,6 +66,9 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/alexdobin/STAR";
     license = licenses.gpl3Plus;
     platforms = platforms.unix;
-    maintainers = [ maintainers.arcadio ];
+    maintainers = with maintainers; [
+      arcadio
+      cameronraysmith
+    ];
   };
 }
