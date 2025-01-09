From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos-test-driver: reformat with latest ruff
Date: Thu, 09 Jan 2025 14:30:18 +0000
Message-ID: <372389.patch.8711bcf71aae@nixpkgs.nixlore.dev>
In-Reply-To: <372389@nixpkgs.nixlore.dev>
References: <372389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372389/commits/8711bcf71aae881c81a32a30b6992dee4ef74ec4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/src/test_driver/__init__.py | 2 +-
 nixos/lib/test-driver/src/test_driver/machine.py  | 3 +--
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/__init__.py b/nixos/lib/test-driver/src/test_driver/__init__.py
index 42b6d29b7671..1c0793aa75a5 100755
--- a/nixos/lib/test-driver/src/test_driver/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/__init__.py
@@ -145,7 +145,7 @@ def main() -> None:
             tic = time.time()
             driver.run_tests()
             toc = time.time()
-            logger.info(f"test script finished in {(toc-tic):.2f}s")
+            logger.info(f"test script finished in {(toc - tic):.2f}s")
 
 
 def generate_driver_symbols() -> None:
diff --git a/nixos/lib/test-driver/src/test_driver/machine.py b/nixos/lib/test-driver/src/test_driver/machine.py
index c423ad8a3fc0..b554f7316779 100644
--- a/nixos/lib/test-driver/src/test_driver/machine.py
+++ b/nixos/lib/test-driver/src/test_driver/machine.py
@@ -702,8 +702,7 @@ class Machine:
 
     def get_tty_text(self, tty: str) -> str:
         status, output = self.execute(
-            f"fold -w$(stty -F /dev/tty{tty} size | "
-            f"awk '{{print $2}}') /dev/vcs{tty}"
+            f"fold -w$(stty -F /dev/tty{tty} size | awk '{{print $2}}') /dev/vcs{tty}"
         )
         return output
 
