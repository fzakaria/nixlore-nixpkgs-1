From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] doc/rl2511: mention cc and ccChooser
Date: Thu, 22 May 2025 18:40:01 +0000
Message-ID: <409851.patch.b6a1b6ec77f5@nixpkgs.nixlore.dev>
In-Reply-To: <409851@nixpkgs.nixlore.dev>
References: <409851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409851/commits/b6a1b6ec77f5cbde18ceb45a39a9a42a2a634064
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2511.section.md | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index c50ae7739abd..4fec7971c26f 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -9,6 +9,9 @@
   and newer series. However, embedded chips without LSX (Loongson SIMD eXtension), such as 2K0300 SoC, are not
   supported. `pkgsCross.loongarch64-linux-embedded` can be used to build software and systems for these platforms.
 
+- Added `cc` as a path towards providing a C compiler without inheriting it inside the standard environment.
+  Packages which wish to pick a compiler can explicitly do it or utilize the new `ccChooser`.
+
 ## Backward Incompatibilities {#sec-nixpkgs-release-25.11-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
