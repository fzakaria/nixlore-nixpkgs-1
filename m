From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flux9s: 1.5.5 -> 1.5.6
Date: Fri, 11 Dec 2026 23:02:52 +0000
Message-ID: <601078.patch.fcfea0587405@nixpkgs.nixlore.dev>
In-Reply-To: <601078@nixpkgs.nixlore.dev>
References: <601078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601078/commits/fcfea05874052c24a2b7e6bb409e64cf9353d776
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flux9s/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flux9s/package.nix b/pkgs/by-name/fl/flux9s/package.nix
index 1ca478d8fad2..e8628c40fe88 100644
--- a/pkgs/by-name/fl/flux9s/package.nix
+++ b/pkgs/by-name/fl/flux9s/package.nix
@@ -10,17 +10,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "flux9s";
-  version = "1.5.5";
+  version = "1.5.6";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "dgunzy";
     repo = "flux9s";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xtZzUTRS9vuUzakpBaonXk0RZTKV8IT1WbxOvAAwo84=";
+    hash = "sha256-DxIU0HL5t/i0eVn8r7zLxK16zNED0f+YazklqHtNI+w=";
   };
 
-  cargoHash = "sha256-08NXTqs17QKkF62aBZr7FIn4P/uxEy7MV5tfB78/6ns=";
+  cargoHash = "sha256-vuXtgZvu+HkB5rKQKL+/33fI5984+jUhpPyUgBIUxgs=";
 
   nativeBuildInputs = [ pkg-config ];
 
