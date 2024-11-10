From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] yarn-berry: add gador as maintainer
Date: Sun, 10 Nov 2024 19:53:14 +0000
Message-ID: <355053.patch.2ff68883bdea@nixpkgs.nixlore.dev>
In-Reply-To: <355053@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053/commits/2ff68883bdea1a0bb9672e496e94b4da45713b89
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/development/tools/yarn-berry/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/yarn-berry/default.nix b/pkgs/development/tools/yarn-berry/default.nix
index 01cd0aa800fe..0c2cce109c35 100644
--- a/pkgs/development/tools/yarn-berry/default.nix
+++ b/pkgs/development/tools/yarn-berry/default.nix
@@ -69,6 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
       ryota-ka
       pyrox0
       DimitarNestorov
+      gador
     ];
     platforms = platforms.unix;
     mainProgram = "yarn";
