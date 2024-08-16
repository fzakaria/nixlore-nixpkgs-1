From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rl-2411.section.md: fix typo
Date: Fri, 16 Aug 2024 20:21:13 +0000
Message-ID: <335200.patch.b485499dd713@nixpkgs.nixlore.dev>
In-Reply-To: <335200@nixpkgs.nixlore.dev>
References: <335200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335200/commits/b485499dd713c0599c57c937be518e66eac91f07
X-GitHub-Login: ShamrockLee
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
