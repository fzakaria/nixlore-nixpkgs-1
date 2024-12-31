From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] helmsman: add sarcasticadmin as maintainer
Date: Tue, 31 Dec 2024 13:46:02 +0000
Message-ID: <369671.patch.9d5d1bd7df8b@nixpkgs.nixlore.dev>
In-Reply-To: <369671@nixpkgs.nixlore.dev>
References: <369671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369671/commits/9d5d1bd7df8baae558a6f16977eaf11af3be14be
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5cc4399755f29a7ecb31810d77d02f4db2baa257)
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
