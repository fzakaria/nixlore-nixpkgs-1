From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cargo-lambda: unpin zig_0_12
Date: Sun, 12 Jan 2025 09:57:55 +0000
Message-ID: <373138.patch.a6089b162780@nixpkgs.nixlore.dev>
In-Reply-To: <373138@nixpkgs.nixlore.dev>
References: <373138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373138/commits/a6089b162780586989e372aead1227d6dd5f73b6
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index af8b9319566e..ba2935c244d0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6749,7 +6749,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
   cargo-lambda = callPackage ../development/tools/rust/cargo-lambda {
-    zig = buildPackages.zig_0_12;
     inherit (darwin.apple_sdk.frameworks) CoreServices Security;
   };
   cargo-ndk = callPackage ../development/tools/rust/cargo-ndk {
