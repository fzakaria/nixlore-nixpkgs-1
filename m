From: "Chandler Swift" <chandler@chandlerswift.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/licenses: fix lens license URL
Date: Sun, 01 Dec 2024 03:30:07 +0000
Message-ID: <360654.patch.96a405932dd2@nixpkgs.nixlore.dev>
In-Reply-To: <360654@nixpkgs.nixlore.dev>
References: <360654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360654/commits/96a405932dd2958facdc607b1a12f65692e63bbb
X-GitHub-Login: ChandlerSwift
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 85b99f329162..11b0314e9d70 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -792,7 +792,7 @@ lib.mapAttrs mkLicense ({
 
   lens = {
     fullName = "Lens Terms of Service Agreement";
-    url = "https://k8slens.dev/licenses/tos";
+    url = "https://k8slens.dev/legal/tos";
     free = false;
   };
 
