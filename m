From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] CONTRIBUTING.md: tighten the expectations of the stable release channels
Date: Sat, 04 May 2024 12:43:29 +0000
Message-ID: <309032.patch.6967082ef4b7@nixpkgs.nixlore.dev>
In-Reply-To: <309032@nixpkgs.nixlore.dev>
References: <309032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309032/commits/6967082ef4b71dbb47b1b3b15fce8507540ac12a
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 CONTRIBUTING.md | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index 8d54124acfd7..6956bff49572 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -484,13 +484,15 @@ The oldest supported release (`YYMM`) can be found using
 nix-instantiate --eval -A lib.trivial.oldestSupportedRelease
 ```
 
-The release branches should generally only receive backwards-compatible changes, both for the Nix expressions and derivations.
+Users should be confident tracking the stable release channels for updates worry-free from breaking changes that will affect them.
+The release branches should only receive backwards-compatible changes, both for the Nix expressions and derivations.
+
 Here are some examples of backwards-compatible changes that are okay to backport:
 - ✔️ New packages, modules and functions
 - ✔️ Security fixes
 - ✔️ Package version updates
   - ✔️ Patch versions with fixes
-  - ✔️ Minor versions with new functionality, but no breaking changes
+  - ✔️ Minor versions with new functionality, verified to include no breaking changes
 
 In addition, major package version updates with breaking changes are also acceptable for:
 - ✔️ Services that would fail without up-to-date client software, such as `spotify`, `steam`, and `discord`
