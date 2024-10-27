From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] verify aarch-linux has only 129mb
Date: Sun, 27 Oct 2024 15:04:18 +0000
Message-ID: <351681.patch.abefbb2ea331@nixpkgs.nixlore.dev>
In-Reply-To: <351681@nixpkgs.nixlore.dev>
References: <351681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351681/commits/abefbb2ea3314f6564c261f085ea4114a21cc2b6
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 nixos/tests/swapspace.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/swapspace.nix b/nixos/tests/swapspace.nix
index 9e362765472b..6198cfc21af2 100644
--- a/nixos/tests/swapspace.nix
+++ b/nixos/tests/swapspace.nix
@@ -13,7 +13,7 @@ import ./make-test-python.nix (
 
     nodes.machine = {
       # aarch64-linux on ofborg is 129M
-      virtualisation.memorySize = 128;
+      virtualisation.memorySize = 1024;
 
       services.swapspace = {
         enable = true;
