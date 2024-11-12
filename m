From: "Xinglu Chen" <public@yoctocell.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] protobuf3: add yoctocell as maintainer
Date: Tue, 12 Nov 2024 09:13:17 +0000
Message-ID: <355381.patch.65622e274d2c@nixpkgs.nixlore.dev>
In-Reply-To: <355381@nixpkgs.nixlore.dev>
References: <355381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355381/commits/65622e274d2c8cb143bde0df0fb86e4d711ceacf
X-GitHub-Login: yoctocell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/protobuf/generic-v3.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/protobuf/generic-v3.nix b/pkgs/development/libraries/protobuf/generic-v3.nix
index cfcaa5551526..8326b2eabb82 100644
--- a/pkgs/development/libraries/protobuf/generic-v3.nix
+++ b/pkgs/development/libraries/protobuf/generic-v3.nix
@@ -52,6 +52,7 @@ mkProtobufDerivation = buildProtobuf: stdenv: stdenv.mkDerivation {
     license = lib.licenses.bsd3;
     mainProgram = "protoc";
     platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ yoctocell ];
   };
 };
 in mkProtobufDerivation(if (stdenv.buildPlatform != stdenv.hostPlatform)
