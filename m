From: "sinavir" <sinavir@sinavir.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/castopod: Increase test timeouts
Date: Sat, 02 Mar 2024 17:43:54 +0000
Message-ID: <292835.patch.301a66e8ea54@nixpkgs.nixlore.dev>
In-Reply-To: <292835@nixpkgs.nixlore.dev>
References: <292835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292835/commits/301a66e8ea54cbfce2ca09a77eff7bf8066464b6
X-GitHub-Login: sinavir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/castopod.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/castopod.nix b/nixos/tests/castopod.nix
index 241705aebd72..29bf8e8cacd8 100644
--- a/nixos/tests/castopod.nix
+++ b/nixos/tests/castopod.nix
@@ -103,7 +103,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }:
 
             driver.get('http://${domain}/cp-install')
 
-            wait = WebDriverWait(driver, 10)
+            wait = WebDriverWait(driver, 20)
 
             wait.until(EC.title_contains("installer"))
 
