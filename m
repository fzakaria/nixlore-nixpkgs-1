From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] homer: add myself as maintainer
Date: Wed, 01 Jan 2025 17:13:08 +0000
Message-ID: <370004.patch.0cc72de8e164@nixpkgs.nixlore.dev>
In-Reply-To: <370004@nixpkgs.nixlore.dev>
References: <370004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370004/commits/0cc72de8e1643d2dcc294bfa47714f8d4311cb81
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 pkgs/by-name/ho/homer/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ho/homer/package.nix b/pkgs/by-name/ho/homer/package.nix
index b97ffb1678c9..221c015814b2 100644
--- a/pkgs/by-name/ho/homer/package.nix
+++ b/pkgs/by-name/ho/homer/package.nix
@@ -61,7 +61,10 @@ stdenvNoCC.mkDerivation rec {
     homepage = "https://homer-demo.netlify.app/";
     changelog = "https://github.com/bastienwirtz/homer/releases";
     license = licenses.asl20;
-    maintainers = with maintainers; [ stunkymonkey ];
+    maintainers = with maintainers; [
+      stunkymonkey
+      christoph-heiss
+    ];
     platforms = platforms.all;
   };
 }
