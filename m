From: "pinage404" <pinage404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kx-aspe-cli: meta fix homepage's URL
Date: Sun, 29 Dec 2024 20:14:53 +0000
Message-ID: <369222.patch.0c30fe6242f7@nixpkgs.nixlore.dev>
In-Reply-To: <369222@nixpkgs.nixlore.dev>
References: <369222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369222/commits/0c30fe6242f713ff9845bad41eaf68e21383f34f
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kx/kx-aspe-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/kx/kx-aspe-cli/package.nix b/pkgs/by-name/kx/kx-aspe-cli/package.nix
index 88be7a402aeb..55cb5b2dff67 100644
--- a/pkgs/by-name/kx/kx-aspe-cli/package.nix
+++ b/pkgs/by-name/kx/kx-aspe-cli/package.nix
@@ -25,7 +25,7 @@ rustPlatform.buildRustPackage rec {
   cargoHash = "sha256-ZZwb5WHKFMAP5yPT1DDi+nWy7rjM/UI6ahagNqTDDMM=";
 
   meta = {
-    homepage = "https://github.com/rustic-rs/rustic";
+    homepage = "https://codeberg.org/keyoxide/kx-aspe-cli";
     changelog = "https://codeberg.org/keyoxide/kx-aspe-cli/src/commit/${src.rev}/CHANGELOG.md";
     description = "Keyoxide profile generator CLI using ASPE";
     mainProgram = "kx-aspe";
