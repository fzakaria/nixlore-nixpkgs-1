From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] rl-2411.section.md: fix typo
Date: Fri, 23 Aug 2024 07:58:54 +0000
Message-ID: <336718.patch.b485499dd713@nixpkgs.nixlore.dev>
In-Reply-To: <336718@nixpkgs.nixlore.dev>
References: <336718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336718/commits/b485499dd713c0599c57c937be518e66eac91f07
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2411.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 5b3888d72c75..92f7e67e7f48 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -330,7 +330,7 @@
 
 - The `vendorHash` of Go packages built with `buildGoModule` can now be overridden with `overrideAttrs`.
   `goModules`, `modRoot`, `vendorHash`, `deleteVendor`, and `proxyVendor` are now passed as derivation attributes.
-  `goModules` and `vendorHash` are no longer placed t under `passthru`.
+  `goModules` and `vendorHash` are no longer placed under `passthru`.
 
 - `hareHook` has been added as the language framework for Hare. From now on, it,
   not the `hare` package, should be added to `nativeBuildInputs` when building
