From: =?utf-8?q?=E0=B9=82=E0=B8=97=E0=B8=AA=E0=B8=BA=E0=B8=95=E0=B8=B1=E0=B8=A5?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] h2o: add toastal to maintainers
Date: Sat, 08 Feb 2025 09:38:35 +0000
Message-ID: <380301.patch.4e479279fdff@nixpkgs.nixlore.dev>
In-Reply-To: <380301@nixpkgs.nixlore.dev>
References: <380301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380301/commits/4e479279fdffa0a629216079bd57933efe2acda7
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/h2/h2o/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
index 276b376e7a67..b5b838945881 100644
--- a/pkgs/by-name/h2/h2o/package.nix
+++ b/pkgs/by-name/h2/h2o/package.nix
@@ -51,7 +51,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Optimized HTTP/1.x, HTTP/2, HTTP/3 server";
     homepage = "https://h2o.examp1e.net";
     license = licenses.mit;
-    maintainers = with maintainers; [ thoughtpolice ];
+    maintainers = with maintainers; [
+      toastal
+      thoughtpolice
+    ];
     platforms = platforms.linux;
   };
 })
