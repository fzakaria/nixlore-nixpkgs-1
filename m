From: "Drewry Pope" <drewrypope@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typo: loosing=>losing
Date: Sun, 15 Dec 2024 03:49:58 +0000
Message-ID: <365294.patch.9b8349baf7e3@nixpkgs.nixlore.dev>
In-Reply-To: <365294@nixpkgs.nixlore.dev>
References: <365294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365294/commits/9b8349baf7e35e3f3de82e86196207c007ee04fa
X-GitHub-Login: dezren39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/label.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/misc/label.nix b/nixos/modules/misc/label.nix
index 3c4c84057dcd..251b77c20f98 100644
--- a/nixos/modules/misc/label.nix
+++ b/nixos/modules/misc/label.nix
@@ -48,7 +48,7 @@ in
         Strings to prefix to the default
         {option}`system.nixos.label`.
 
-        Useful for not loosing track of configurations built with
+        Useful for not losing track of configurations built with
         different options, e.g.:
 
         ```
