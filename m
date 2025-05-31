From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] doc/rl-25.11: Preferring `meta.mainProgram` over `pname` can change build behaviour
Date: Sat, 31 May 2025 21:53:42 +0000
Message-ID: <412771.patch.efa5babda64b@nixpkgs.nixlore.dev>
In-Reply-To: <412771@nixpkgs.nixlore.dev>
References: <412771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412771/commits/efa5babda64b72a93c6e6b1961b882e8d1d077a8
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2511.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index 00060c7bc69f..58322699867e 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -27,7 +27,7 @@
 
 ### Breaking changes {#sec-nixpkgs-release-25.11-lib-breaking}
 
-- Create the first release note entry in this section!
+- `versionCheckHook`: Packages that previously relied solely on `pname` to locate the program used to version check, but have a differing `meta.mainProgram` entry, might now fail.
 
 
 ### Deprecations {#sec-nixpkgs-release-25.11-lib-deprecations}
