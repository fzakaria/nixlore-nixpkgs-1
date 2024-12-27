From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] OWNERS: maintain issue and pull request templates
Date: Fri, 27 Dec 2024 22:07:42 +0000
Message-ID: <368656.patch.43ee4496ca6b@nixpkgs.nixlore.dev>
In-Reply-To: <368656@nixpkgs.nixlore.dev>
References: <368656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368656/commits/43ee4496ca6bce916797648314ace45c6423943d
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also sorts the CI list alphabetically and indents it like the rest of the file.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 ci/OWNERS | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index bf6e070d80e4..f15aef4ffde1 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -14,12 +14,13 @@
 # Processing of this file is implemented in workflows/codeowners-v2.yml
 
 # CI
-/.github/workflows @NixOS/Security @Mic92 @zowoq @infinisil @azuwis
+/.github/*_TEMPLATE*                    @SigmaSquadron
+/.github/workflows                      @NixOS/Security @Mic92 @zowoq @infinisil @azuwis
 /.github/workflows/check-nix-format.yml @infinisil
-/.github/workflows/nixpkgs-vet.yml @infinisil @philiptaron
-/.github/workflows/codeowners-v2.yml @infinisil
-/ci @infinisil @philiptaron @NixOS/Security
-/ci/OWNERS @infinisil @philiptaron
+/.github/workflows/codeowners-v2.yml    @infinisil
+/.github/workflows/nixpkgs-vet.yml      @infinisil @philiptaron
+/ci                                     @infinisil @philiptaron @NixOS/Security
+/ci/OWNERS                              @infinisil @philiptaron
 
 # Development support
 /.editorconfig @Mic92 @zowoq
