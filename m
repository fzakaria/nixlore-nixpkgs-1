From: "Michael Bishop" <cleverca22@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/20] restore the unknown
Date: Tue, 07 May 2024 17:20:25 +0000
Message-ID: <309896.patch.b3372542107e@nixpkgs.nixlore.dev>
In-Reply-To: <309896@nixpkgs.nixlore.dev>
References: <309896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309896/commits/b3372542107edcde49085d71b2a9562799bc9b8d
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/examples.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index a4c9a7e14a6c..2db094d928ad 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -135,7 +135,7 @@ rec {
   };
 
   riscv32-nommu = {
-    config = "riscv32-linux-uclibc";
+    config = "riscv32-unknown-linux-uclibc";
     libc = "uclibc";
     gcc.arch = "rv32ima";
     gcc.abi = "ilp32";
