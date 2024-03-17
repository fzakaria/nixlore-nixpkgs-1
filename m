From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/72] lib: add x86_64-freebsd back to flake-systems
Date: Sun, 17 Mar 2024 07:48:44 +0000
Message-ID: <296581.patch.c3154d46403d@nixpkgs.nixlore.dev>
In-Reply-To: <296581@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581/commits/c3154d46403d20b865c6377f3d32c6a244c1dbc6
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/flake-systems.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/lib/systems/flake-systems.nix b/lib/systems/flake-systems.nix
index b1988c6a4fbb..2128f06b53f7 100644
--- a/lib/systems/flake-systems.nix
+++ b/lib/systems/flake-systems.nix
@@ -24,6 +24,5 @@
   "armv5tel-linux"
   "powerpc64le-linux"
   "riscv64-linux"
-
-  # "x86_64-freebsd" is excluded because it is mostly broken
+  "x86_64-freebsd"
 ]
