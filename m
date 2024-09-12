From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tandoor-recipes: Fix formatting string
Date: Thu, 12 Sep 2024 09:31:32 +0000
Message-ID: <341353.patch.19c3ea3fddc4@nixpkgs.nixlore.dev>
In-Reply-To: <341353@nixpkgs.nixlore.dev>
References: <341353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341353/commits/19c3ea3fddc4c43f206b6bc2410d32c31eed1a12
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And clarify the message, since some of the URLs it refuses to try to
visit are just "#".
---
 nixos/tests/tandoor-recipes-script-name.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/tandoor-recipes-script-name.nix b/nixos/tests/tandoor-recipes-script-name.nix
index 9010ffa3ccfa..6216d67b8084 100644
--- a/nixos/tests/tandoor-recipes-script-name.nix
+++ b/nixos/tests/tandoor-recipes-script-name.nix
@@ -78,7 +78,7 @@ import ./make-test-python.nix (
                         elif value.startswith("/"):
                             self.urls.append(f"{origin_url}{value}")
                         else:
-                            print("Ignoring external URL: {value}")
+                            print(f"Ignoring non-path URL: {value}")
 
                         break
 
