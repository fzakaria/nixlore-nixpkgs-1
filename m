From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: Add missing debian12 attribute names
Date: Thu, 05 Sep 2024 12:06:28 +0000
Message-ID: <339780.patch.5ac6c5261dfc@nixpkgs.nixlore.dev>
In-Reply-To: <339780@nixpkgs.nixlore.dev>
References: <339780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339780/commits/5ac6c5261dfcf80a295f2e41ebf7d6919d5f0c46
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes 7ec994050c91e, which added the debian12* attributes, but did not
update the documentation

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 doc/build-helpers/special/vm-tools.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/build-helpers/special/vm-tools.section.md b/doc/build-helpers/special/vm-tools.section.md
index 8feab04902d8..46ced7cd9990 100644
--- a/doc/build-helpers/special/vm-tools.section.md
+++ b/doc/build-helpers/special/vm-tools.section.md
@@ -125,6 +125,8 @@ A set of functions that build a predefined set of minimal Linux distributions im
   * `debian10x86_64`
   * `debian11i386`
   * `debian11x86_64`
+  * `debian12i386`
+  * `debian12x86_64`
 
 ### Attributes {#vm-tools-diskImageFuns-attributes}
 
