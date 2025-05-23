From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] doc/rl2511: mention `crossStdenv` in favor over `pkgsCross`
Date: Fri, 23 May 2025 06:53:03 +0000
Message-ID: <410056.patch.0be7afc703a7@nixpkgs.nixlore.dev>
In-Reply-To: <410056@nixpkgs.nixlore.dev>
References: <410056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410056/commits/0be7afc703a72e0296554c40b81cd3439abaa2ee
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2511.section.md | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index 33a2138756b7..bd6b6a6330ad 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -9,6 +9,9 @@
   and newer series. However, embedded chips without LSX (Loongson SIMD eXtension), such as 2K0300 SoC, are not
   supported. `pkgsCross.loongarch64-linux-embedded` can be used to build software and systems for these platforms.
 
+- A new cross compilation mechanism called `crossStdenv` has been added. It is recommended to use `crossStdenv` as
+  variants such as `pkgsCross`, `pkgsLLVM`, and `pkgsStatic` usage will no longer be permitted to be used in nixpkgs.
+
 ## Backward Incompatibilities {#sec-nixpkgs-release-25.11-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
