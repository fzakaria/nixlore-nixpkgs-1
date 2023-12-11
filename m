From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] r2modman: specify meta.mainProgram
Date: Mon, 11 Dec 2023 00:56:20 +0000
Message-ID: <273455.patch.af559e0e3ce0@nixpkgs.nixlore.dev>
In-Reply-To: <273455@nixpkgs.nixlore.dev>
References: <273455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273455/commits/af559e0e3ce002b2005009e933af97c5a9fb11d2
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to @Gerg-L from PR #273430.
---
 pkgs/games/r2modman/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/r2modman/default.nix b/pkgs/games/r2modman/default.nix
index af364c9231c3..999ea2f1787e 100644
--- a/pkgs/games/r2modman/default.nix
+++ b/pkgs/games/r2modman/default.nix
@@ -114,5 +114,6 @@ stdenv.mkDerivation rec {
     license = licenses.mit;
     maintainers = with maintainers; [ aidalgol huantian ];
     inherit (electron.meta) platforms;
+    mainProgram = pname;
   };
 }
