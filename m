From: "Nicholas Ciechanowski" <nciechanowski@nexigen.digital>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pay-respects: add curl to fix macos
Date: Sun, 19 Jan 2025 13:16:25 +0000
Message-ID: <375054.patch.168a52a50a46@nixpkgs.nixlore.dev>
In-Reply-To: <375054@nixpkgs.nixlore.dev>
References: <375054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375054/commits/168a52a50a46fd64719d9eb96954a59460924bfc
X-GitHub-Login: ALameLlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pay-respects/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pa/pay-respects/package.nix b/pkgs/by-name/pa/pay-respects/package.nix
index a3a0028561bc..09ccbb3cb88c 100644
--- a/pkgs/by-name/pa/pay-respects/package.nix
+++ b/pkgs/by-name/pa/pay-respects/package.nix
@@ -4,6 +4,7 @@
   rustPlatform,
   pkg-config,
   openssl,
+  curl,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "pay-respects";
@@ -25,6 +26,7 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [
     openssl
+    curl
   ];
 
   meta = {
