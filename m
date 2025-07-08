From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] codex: 0.2.0 -> 0.3.0
Date: Tue, 08 Jul 2025 08:58:39 +0000
Message-ID: <423436.patch.66df7f432957@nixpkgs.nixlore.dev>
In-Reply-To: <423436@nixpkgs.nixlore.dev>
References: <423436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423436/commits/66df7f432957c7f60840bf91f235317858a9f266
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codex/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
index 38f7e5f5a2fc..0fe9de77cf04 100644
--- a/pkgs/by-name/co/codex/package.nix
+++ b/pkgs/by-name/co/codex/package.nix
@@ -9,13 +9,13 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "codex";
-  version = "0.2.0";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "openai";
     repo = "codex";
     tag = "rust-v${finalAttrs.version}";
-    hash = "sha256-lpZsECLWmoGJYafL3FlmR6WwOcynGgqWq6IUB+/y6lY=";
+    hash = "sha256-OyQCCBw9JZ8at7FMh4iqUbXqAjRJx5yb7AkGX+QiXk4=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/codex-rs";
