From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] komga: add tebriel to maintainers
Date: Sun, 22 Dec 2024 03:37:22 +0000
Message-ID: <367281.patch.98891a2ea040@nixpkgs.nixlore.dev>
In-Reply-To: <367281@nixpkgs.nixlore.dev>
References: <367281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367281/commits/98891a2ea0407d3f9abdef13092f2c1a59e0f647
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/komga/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ko/komga/package.nix b/pkgs/by-name/ko/komga/package.nix
index 8afc916c7a66..38764f7e8612 100644
--- a/pkgs/by-name/ko/komga/package.nix
+++ b/pkgs/by-name/ko/komga/package.nix
@@ -33,7 +33,10 @@ stdenvNoCC.mkDerivation rec {
     homepage = "https://komga.org/";
     license = lib.licenses.mit;
     platforms = jdk23_headless.meta.platforms;
-    maintainers = with lib.maintainers; [ govanify ];
+    maintainers = with lib.maintainers; [
+      tebriel
+      govanify
+    ];
     mainProgram = "komga";
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
   };
