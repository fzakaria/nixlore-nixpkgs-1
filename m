From: "Lorenzo Manacorda" <lorenzo@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] go-ethereum: fix incorrect license
Date: Fri, 31 Jan 2025 15:52:42 +0000
Message-ID: <378301.patch.cd1cf641441a@nixpkgs.nixlore.dev>
In-Reply-To: <378301@nixpkgs.nixlore.dev>
References: <378301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378301/commits/cd1cf641441a2fab192f2cd3574a4924014184cf
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cf. upstream at https://github.com/ethereum/go-ethereum/blob/master/README.md#license
---
 pkgs/by-name/go/go-ethereum/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/go-ethereum/package.nix b/pkgs/by-name/go/go-ethereum/package.nix
index bd9a740f73d4..abff2184e684 100644
--- a/pkgs/by-name/go/go-ethereum/package.nix
+++ b/pkgs/by-name/go/go-ethereum/package.nix
@@ -72,8 +72,8 @@ buildGoModule rec {
     homepage = "https://geth.ethereum.org/";
     description = "Official golang implementation of the Ethereum protocol";
     license = with licenses; [
-      lgpl3Plus
-      gpl3Plus
+      lgpl3Only
+      gpl3Only
     ];
     maintainers = with maintainers; [ RaghavSood ];
     mainProgram = "geth";
