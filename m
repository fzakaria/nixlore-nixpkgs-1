From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.systems.examples.riscv64-musl: init
Date: Wed, 14 May 2025 11:23:18 +0000
Message-ID: <406996.patch.e4da1f61ba61@nixpkgs.nixlore.dev>
In-Reply-To: <406996@nixpkgs.nixlore.dev>
References: <406996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406996/commits/e4da1f61ba61379eb48a8655c2152df16ee5557d
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/examples.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index de33fce3e8eb..7378b3bc5ecb 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -146,6 +146,10 @@ rec {
   riscv64 = riscv "64";
   riscv32 = riscv "32";
 
+  riscv64-musl = {
+    config = "riscv64-unknown-linux-musl";
+  };
+
   riscv64-embedded = {
     config = "riscv64-none-elf";
     libc = "newlib";
