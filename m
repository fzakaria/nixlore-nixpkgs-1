From: "Philipp Bartsch" <phil@grmr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] oxigraph: add tnias to maintainers
Date: Fri, 30 May 2025 20:34:41 +0000
Message-ID: <412464.patch.8a46ae0b14e1@nixpkgs.nixlore.dev>
In-Reply-To: <412464@nixpkgs.nixlore.dev>
References: <412464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412464/commits/8a46ae0b14e1c722e177a8fd3fd78ab478c637e2
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxigraph/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ox/oxigraph/package.nix b/pkgs/by-name/ox/oxigraph/package.nix
index 9b85bc6e75ec..eb9760d041d7 100644
--- a/pkgs/by-name/ox/oxigraph/package.nix
+++ b/pkgs/by-name/ox/oxigraph/package.nix
@@ -53,7 +53,10 @@ rustPlatform.buildRustPackage rec {
       "aarch64-linux"
       "aarch64-darwin"
     ];
-    maintainers = with maintainers; [ astro ];
+    maintainers = with maintainers; [
+      astro
+      tnias
+    ];
     license = with licenses; [
       asl20
       mit
