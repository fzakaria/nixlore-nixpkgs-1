From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] helmsman: add sarcasticadmin as maintainer
Date: Mon, 11 Nov 2024 22:43:55 +0000
Message-ID: <355293.patch.5cc4399755f2@nixpkgs.nixlore.dev>
In-Reply-To: <355293@nixpkgs.nixlore.dev>
References: <355293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355293/commits/5cc4399755f29a7ecb31810d77d02f4db2baa257
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helmsman/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/helmsman/package.nix b/pkgs/by-name/he/helmsman/package.nix
index d78753c79ccd..f3f5136ab4de 100644
--- a/pkgs/by-name/he/helmsman/package.nix
+++ b/pkgs/by-name/he/helmsman/package.nix
@@ -27,6 +27,9 @@ buildGoModule rec {
     mainProgram = "helmsman";
     homepage = "https://github.com/Praqma/helmsman";
     license = licenses.mit;
-    maintainers = with maintainers; [ lynty ];
+    maintainers = with maintainers; [
+      lynty
+      sarcasticadmin
+    ];
   };
 }
