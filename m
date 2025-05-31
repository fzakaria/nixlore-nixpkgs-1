From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] doc/rl-25.11: Changing `meta.mainProgram` may lead to a package rebuild
Date: Sat, 31 May 2025 21:53:39 +0000
Message-ID: <412771.patch.1c8eb8084364@nixpkgs.nixlore.dev>
In-Reply-To: <412771@nixpkgs.nixlore.dev>
References: <412771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412771/commits/1c8eb8084364becc717c842e46ec4a5065d5a948
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2511.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index dc12ad11a466..00060c7bc69f 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -19,7 +19,7 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- Create the first release note entry in this section!
+- `meta.mainProgram`: Changing this `meta` entry can lead to a package rebuild due to being used to determine the `mainProgram` environment variable.
 
 ## Nixpkgs Library {#sec-nixpkgs-release-25.11-lib}
 
