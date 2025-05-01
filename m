From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] doc/rl2505: mention addition of `packageJSON` to `buildNpmPackage`
Date: Thu, 01 May 2025 21:07:12 +0000
Message-ID: <403450.patch.8621f5cf3f88@nixpkgs.nixlore.dev>
In-Reply-To: <403450@nixpkgs.nixlore.dev>
References: <403450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403450/commits/8621f5cf3f882d0912d6eadfd537d98ce75e4c56
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2505.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
index 3cacdba9d051..aba538550fe8 100644
--- a/doc/release-notes/rl-2505.section.md
+++ b/doc/release-notes/rl-2505.section.md
@@ -361,6 +361,8 @@
   There is also a breaking change in the handling of CUDA. Instead of using a CUDA compatible jaxlib
   as before, you can use plugins like `python3Packages.jax-cuda12-plugin`.
 
+- `buildNpmPackage` now supports a `packageJSON` attribute (`null` by default) to optionally provide a path to `package.json` and correctly enabling rebuilds when the file changes.
+
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
 ## Other Notable Changes {#sec-nixpkgs-release-25.05-notable-changes}
