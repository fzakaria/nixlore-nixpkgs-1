From: "toastal" <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nodePackages.pscid: add mainProgram
Date: Fri, 19 Jan 2024 15:31:16 +0000
Message-ID: <282080.patch.3bf0fc28812f@nixpkgs.nixlore.dev>
In-Reply-To: <282080@nixpkgs.nixlore.dev>
References: <282080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282080/commits/3bf0fc28812f5de72f99794097f49f242e692dba
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/main-programs.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/node-packages/main-programs.nix b/pkgs/development/node-packages/main-programs.nix
index d1a814e7a14b..82d9cb2ddbfb 100644
--- a/pkgs/development/node-packages/main-programs.nix
+++ b/pkgs/development/node-packages/main-programs.nix
@@ -52,6 +52,7 @@
   purescript-psa = "psa";
   purs-tidy = "purs-tidy";
   purty = "purty";
+  pscid = "pscid";
   remod-cli = "remod";
   svelte-language-server = "svelteserver";
   teck-programmer = "teck-firmware-upgrade";
