From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] emilua: add lucasew as maintainer
Date: Thu, 05 Sep 2024 20:24:35 +0000
Message-ID: <339898.patch.b9732794c275@nixpkgs.nixlore.dev>
In-Reply-To: <339898@nixpkgs.nixlore.dev>
References: <339898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339898/commits/b9732794c275a1756e09b04d246bd709e101903d
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/development/interpreters/emilua/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/emilua/default.nix b/pkgs/development/interpreters/emilua/default.nix
index bb8b22069f86..22affc8b9add 100644
--- a/pkgs/development/interpreters/emilua/default.nix
+++ b/pkgs/development/interpreters/emilua/default.nix
@@ -128,7 +128,7 @@ stdenv.mkDerivation (self: {
     mainProgram = "emilua";
     homepage = "https://emilua.org/";
     license = licenses.boost;
-    maintainers = with maintainers; [ manipuladordedados ];
+    maintainers = with maintainers; [ manipuladordedados lucasew ];
     platforms = platforms.linux;
   };
 })
