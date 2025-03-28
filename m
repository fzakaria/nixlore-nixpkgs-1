From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] yarr: add myself as maintainer
Date: Fri, 28 Mar 2025 08:04:58 +0000
Message-ID: <393922.patch.8b4a849da3e0@nixpkgs.nixlore.dev>
In-Reply-To: <393922@nixpkgs.nixlore.dev>
References: <393922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393922/commits/8b4a849da3e0e0dd5b61750e1c0e61684441585c
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using the package actively and care about it, maintaining it
properly.

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 pkgs/by-name/ya/yarr/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ya/yarr/package.nix b/pkgs/by-name/ya/yarr/package.nix
index b54d2f69f91a..8afed9689fbe 100644
--- a/pkgs/by-name/ya/yarr/package.nix
+++ b/pkgs/by-name/ya/yarr/package.nix
@@ -43,6 +43,9 @@ buildGoModule rec {
     homepage = "https://github.com/nkanaev/yarr";
     changelog = "https://github.com/nkanaev/yarr/blob/v${version}/doc/changelog.txt";
     license = licenses.mit;
-    maintainers = with maintainers; [ sikmir ];
+    maintainers = with maintainers; [
+      sikmir
+      christoph-heiss
+    ];
   };
 }
