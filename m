From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] uutils-coreutils: Add myself as maintainer
Date: Tue, 27 May 2025 11:53:50 +0000
Message-ID: <411367.patch.f26bd9d63066@nixpkgs.nixlore.dev>
In-Reply-To: <411367@nixpkgs.nixlore.dev>
References: <411367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411367/commits/f26bd9d630661a511ad75d35752db80947263ee7
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/uu/uutils-coreutils/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/uu/uutils-coreutils/package.nix b/pkgs/by-name/uu/uutils-coreutils/package.nix
index 1a43ed4ae530..6c4929e771c4 100644
--- a/pkgs/by-name/uu/uutils-coreutils/package.nix
+++ b/pkgs/by-name/uu/uutils-coreutils/package.nix
@@ -70,7 +70,10 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://github.com/uutils/coreutils";
     changelog = "https://github.com/uutils/coreutils/releases/tag/${finalAttrs.version}";
-    maintainers = with lib.maintainers; [ siraben ];
+    maintainers = with lib.maintainers; [
+      siraben
+      matthiasbeyer
+    ];
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
   };
