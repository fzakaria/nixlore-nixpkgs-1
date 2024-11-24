From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gopass-jsonapi: add doronbehar as maintainer
Date: Sun, 24 Nov 2024 16:36:52 +0000
Message-ID: <358760.patch.73bdf512abcc@nixpkgs.nixlore.dev>
In-Reply-To: <358760@nixpkgs.nixlore.dev>
References: <358760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358760/commits/73bdf512abccfeb1c4526ef03d394193464fdf43
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gopass/jsonapi.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/gopass/jsonapi.nix b/pkgs/tools/security/gopass/jsonapi.nix
index be5ec4f0f0f8..3b1373f1d565 100644
--- a/pkgs/tools/security/gopass/jsonapi.nix
+++ b/pkgs/tools/security/gopass/jsonapi.nix
@@ -44,7 +44,10 @@ buildGoModule rec {
     homepage = "https://github.com/gopasspw/gopass-jsonapi";
     changelog = "https://github.com/gopasspw/gopass-jsonapi/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ maxhbr ];
+    maintainers = with lib.maintainers; [
+      maxhbr
+      doronbehar
+    ];
     mainProgram = "gopass-jsonapi";
   };
 }
