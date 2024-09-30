From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] doc/as-a-function: Command line us of system and crossSystem are ok
Date: Mon, 30 Sep 2024 08:39:20 +0000
Message-ID: <345459.patch.4fd048a763a7@nixpkgs.nixlore.dev>
In-Reply-To: <345459@nixpkgs.nixlore.dev>
References: <345459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345459/commits/4fd048a763a7fd02f20f0c59918e24fab3e19215
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/using/as-a-function.chapter.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/using/as-a-function.chapter.md b/doc/using/as-a-function.chapter.md
index 97a709edd761..c02693f31122 100644
--- a/doc/using/as-a-function.chapter.md
+++ b/doc/using/as-a-function.chapter.md
@@ -95,6 +95,8 @@ in pkgs.hello
 
 ### Legacy arguments `system`, `localSystem` and `crossSystem` {#sec-nixpkgs-arguments-systems-legacy}
 
+`crossSystem` and `system` (or `localSystem`) are ok to use on the command line, but are not recommended for pure Nix code (such as Nix flakes), or Nix code that manages the invocation of the Nixpkgs function.
+
 These parameters existed before [`hostPlatform` and `buildPlatform`](#sec-nixpkgs-arguments-platforms) were introduced.
 They are still supported, but are not recommended for new code.
 
