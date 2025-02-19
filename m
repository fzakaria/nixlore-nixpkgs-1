From: =?utf-8?q?Aurimas_Bla=C5=BEulionis?= <0x60@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] doc: 24.11: release note for syncthing changes
Date: Wed, 19 Feb 2025 17:43:11 +0000
Message-ID: <383442.patch.715ba701fa4a@nixpkgs.nixlore.dev>
In-Reply-To: <383442@nixpkgs.nixlore.dev>
References: <383442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383442/commits/715ba701fa4a4e48f2e2bdae81d25c7274d9cc73
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2411.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index fc335a19f4ef..cd6c7fcdb5bc 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -933,6 +933,8 @@
 
 - `buildNimSbom` was added as an alternative to `buildNimPackage`. `buildNimSbom` uses [SBOMs](https://cyclonedx.org/) to generate packages whereas `buildNimPackage` uses a custom JSON lockfile format.
 
+- `services.syncthing.folders.<name>.devices` now accepts an `attrset`, allowing to set `encryptionPassword` file for a device.
+
 ## Detailed Migration Information {#sec-release-24.11-migration}
 
 ### `sound` options removal {#sec-release-24.11-migration-sound}
