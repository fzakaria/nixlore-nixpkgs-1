From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/wstunnel: remove unneeded function args
Date: Wed, 04 Jun 2025 23:21:06 +0000
Message-ID: <414091.patch.e9e9db0de64e@nixpkgs.nixlore.dev>
In-Reply-To: <414091@nixpkgs.nixlore.dev>
References: <414091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414091/commits/e9e9db0de64e4bdddcf8b8c789b75ccaa56d7085
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/wstunnel.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/tests/wstunnel.nix b/nixos/tests/wstunnel.nix
index 12547213f20b..7a0a8ce3496a 100644
--- a/nixos/tests/wstunnel.nix
+++ b/nixos/tests/wstunnel.nix
@@ -1,5 +1,3 @@
-{ lib, ... }:
-
 let
   certs = import ./common/acme/server/snakeoil-certs.nix;
   domain = certs.domain;
