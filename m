From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] llm-ls: set buildAndTestSubdir
Date: Fri, 24 May 2024 00:18:00 +0000
Message-ID: <314132.patch.dc9f57c22980@nixpkgs.nixlore.dev>
In-Reply-To: <314132@nixpkgs.nixlore.dev>
References: <314132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314132/commits/dc9f57c229809c2c1ed8abe004935693a644101e
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/llm-ls/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ll/llm-ls/package.nix b/pkgs/by-name/ll/llm-ls/package.nix
index d9fb4d6f60f6..9f1fca3eabea 100644
--- a/pkgs/by-name/ll/llm-ls/package.nix
+++ b/pkgs/by-name/ll/llm-ls/package.nix
@@ -21,6 +21,8 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-7McUyQjnCuV0JG65hUoR8TtB4vrjiEO1l7NXYochgG8=";
 
+  buildAndTestSubdir = "crates/llm-ls";
+
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [ openssl ];
