From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.systems.flakeExposed: add loongarch64-linux
Date: Tue, 29 Apr 2025 14:44:11 +0000
Message-ID: <402842.patch.d389a9f20bd8@nixpkgs.nixlore.dev>
In-Reply-To: <402842@nixpkgs.nixlore.dev>
References: <402842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402842/commits/d389a9f20bd89f7125c7c6964aa4a2d873cc92e5
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/flake-systems.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/systems/flake-systems.nix b/lib/systems/flake-systems.nix
index 851dc1af7181..89e7a85c5f3f 100644
--- a/lib/systems/flake-systems.nix
+++ b/lib/systems/flake-systems.nix
@@ -24,5 +24,6 @@
   # "armv5tel-linux" is excluded because it is not bootstrapped
   "powerpc64le-linux"
   "riscv64-linux"
+  "loongarch64-linux"
   "x86_64-freebsd"
 ]
