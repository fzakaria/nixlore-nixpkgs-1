From: "Elliot Speck" <11192354+Arcayr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mitm6: remove arcayr from maintainers
Date: Fri, 21 Jun 2024 04:08:15 +0000
Message-ID: <321416.patch.2f0a45e42e5e@nixpkgs.nixlore.dev>
In-Reply-To: <321416@nixpkgs.nixlore.dev>
References: <321416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321416/commits/2f0a45e42e5eafd5223c844ca404296c9050bea9
X-GitHub-Login: arcayr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/mitm6/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/mitm6/default.nix b/pkgs/tools/security/mitm6/default.nix
index f3626355fbb1..518b61fd8d4b 100644
--- a/pkgs/tools/security/mitm6/default.nix
+++ b/pkgs/tools/security/mitm6/default.nix
@@ -32,6 +32,6 @@ python3.pkgs.buildPythonApplication rec {
     mainProgram = "mitm6";
     homepage = "https://github.com/dirkjanm/mitm6";
     license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ arcayr ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
