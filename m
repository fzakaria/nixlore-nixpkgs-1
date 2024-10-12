From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] OWNERS: Only request @infinisil for OWNERS changes
Date: Sat, 12 Oct 2024 02:27:07 +0000
Message-ID: <348026.patch.0471dd41e0f2@nixpkgs.nixlore.dev>
In-Reply-To: <348026@nixpkgs.nixlore.dev>
References: <348026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348026/commits/0471dd41e0f28b3628fe4cb4ac997132355cb478
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was the original intention, but lower matching entries take
precedence, so it never worked!

Note that before the move to ci/OWNERS, .github/CODEOWNERS had no owner
itself, and I might also remove myself again if it turns out to be too
much noise.
---
 ci/OWNERS | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index 62ab9a1934c3..ca223caf8553 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -18,8 +18,8 @@
 /.github/workflows/check-nix-format.yml @infinisil
 /.github/workflows/nixpkgs-vet.yml @infinisil @philiptaron
 /.github/workflows/codeowners-v2.yml @infinisil
-/ci/OWNERS @infinisil
 /ci @infinisil @philiptaron @NixOS/Security
+/ci/OWNERS @infinisil
 
 # Development support
 /.editorconfig @Mic92 @zowoq
